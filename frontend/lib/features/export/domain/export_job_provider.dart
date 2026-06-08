import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/core/websocket/websocket_service.dart';
import 'package:frontend/features/export/domain/export_repository_providers.dart';
import 'package:frontend/features/export/domain/i_export_repository.dart';
import 'package:frontend/shared/models/enums/tipo_export.dart';
import 'package:frontend/shared/models/request/export_request.dart';
import 'package:frontend/shared/models/response/export_job_status_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la generazione parallela di tutti e 3 i tipi di export.
///
/// Lo stato è una mappa [TipoExport] su [AsyncValue<ExportJobStatusResponse?>]
/// che permette a ogni card di reagire in modo indipendente.
///
/// Il monitoraggio dello stato avviene tramite notifiche push WebSocket STOMP
/// sul topic [ApiConstants.wsTopicExport]: quando il backend completa il job
/// (DONE o ERROR) invia un messaggio su `/topic/export/{jobId}` e il notifier
/// aggiorna lo stato senza alcun polling HTTP.
///
/// **Fallback al reconnect**: se il WebSocket si disconnette mentre un job è
/// in esecuzione, al reconnect viene eseguita una singola chiamata REST per
  /// recuperare lo stato corrente del job: evitando che una disconnessione
/// temporanea blocchi il completamento dell'export.
class ExportAllNotifier
    extends BaseViewModel<Map<TipoExport, AsyncValue<ExportJobStatusResponse?>>> {
  late IExportRepository _repo;
  late WebSocketService _ws;

  /// Mappa jobId a TipoExport per il fallback REST al reconnect.
  final Map<String, TipoExport> _jobsAttivi = {};

  /// Subscription allo stream di connessione WebSocket (per cleanup in dispose).
  StreamSubscription<bool>? _connessioneSub;

  @override
  Future<Map<TipoExport, AsyncValue<ExportJobStatusResponse?>>> build() async {
    _repo = ref.watch(exportRepositoryProvider);
    _ws = ref.watch(webSocketProvider);

    ref.onDispose(_cleanup);

    // Ascolta i cambi di connessione WS: al reconnect controlla lo stato dei
    // job ancora attivi con una singola chiamata REST per ciascuno.
    _connessioneSub = _ws.connectionState.listen((connesso) {
      if (connesso) _fallbackRestSuReconnect();
    });

    return {for (final t in TipoExport.values) t: const AsyncData(null)};
  }

  /// Avvia i 3 job in parallelo (fire-and-forget per tipo) con
  /// mese e anno opzionali per PRESENZE_MENSILI e RIEPILOGO_DOCENTI.
  void avviaAll(int edizioneId, int? mese, int? anno) {
    _jobsAttivi.clear();
    state = AsyncData(
      {for (final t in TipoExport.values) t: const AsyncLoading()},
    );
    for (final tipo in TipoExport.values) {
      unawaited(_avviaUno(tipo, edizioneId, mese, anno));
    }
  }

  Future<void> _avviaUno(
    TipoExport tipo,
    int edizioneId,
    int? mese,
    int? anno,
  ) async {
    try {
      final job = await _repo.avvia(
        ExportRequest(
          tipo: tipo,
          edizioneId: edizioneId,
          mese: mese,
          anno: anno,
        ),
      );
      _updateJobState(
        tipo,
        AsyncData(
          ExportJobStatusResponse(jobId: job.jobId, stato: job.stato),
        ),
      );
      _wsSubscribeJob(tipo, job.jobId);
    } catch (e, st) {
      _updateJobState(tipo, AsyncError(e, st));
    }
  }

  /// Sottoscrive al topic STOMP del job per ricevere la notifica di completamento.
  ///
  /// Il topic `/topic/export/{jobId}` viene pubblicato dal backend alla fine
  /// del job (DONE o ERROR). Il callback deserializza il payload JSON e
  /// aggiorna lo stato del notifier, poi rimuove il job dalla mappa attivi
  /// e cancella la subscription (il topic non riceverà altri messaggi).
  void _wsSubscribeJob(TipoExport tipo, String jobId) {
    final topic = ApiConstants.wsTopicExport(jobId);
    _jobsAttivi[jobId] = tipo;

    _ws.subscribe(topic, (frame) {
      if (frame.body == null) return;
      try {
        final json = jsonDecode(frame.body!) as Map<String, dynamic>;
        final status = ExportJobStatusResponse.fromJson(json);
        _updateJobState(tipo, AsyncData(status));
        // Job concluso: rimuove dalla mappa attivi e cancella subscription
        _jobsAttivi.remove(jobId);
        _ws.unsubscribe(topic);
      } catch (e, st) {
        _updateJobState(tipo, AsyncError(e, st));
        _jobsAttivi.remove(jobId);
        _ws.unsubscribe(topic);
      }
    });
  }

  /// Recupera lo stato corrente via REST per i job ancora attivi.
  ///
  /// Chiamato al reconnect WebSocket: se il WS era disconnesso durante il
  /// completamento del job, la notifica push è andata persa. Una singola
  /// chiamata REST per job assicura che il frontend si sincronizzi.
  Future<void> _fallbackRestSuReconnect() async {
    final jobsSnapshot = Map<String, TipoExport>.from(_jobsAttivi);
    for (final entry in jobsSnapshot.entries) {
      final jobId = entry.key;
      final tipo = entry.value;
      try {
        final status = await _repo.ottieniStato(jobId);
        _updateJobState(tipo, AsyncData(status));
        if (status.stato == 'DONE' || status.stato == 'ERROR') {
          _jobsAttivi.remove(jobId);
          _ws.unsubscribe(ApiConstants.wsTopicExport(jobId));
        }
      } catch (_) {
        // Fallback best-effort: se fallisce la REST, il WS è ora connesso
        // e la subscription è attiva: si riceverà la notifica normalmente.
      }
    }
  }

  /// Cancella subscriptions WS attive e stream subscription al reconnect.
  void _cleanup() {
    _connessioneSub?.cancel();
    for (final jobId in _jobsAttivi.keys) {
      _ws.unsubscribe(ApiConstants.wsTopicExport(jobId));
    }
    _jobsAttivi.clear();
  }

  void _updateJobState(
    TipoExport tipo,
    AsyncValue<ExportJobStatusResponse?> value,
  ) {
    final current = state.valueOrNull ?? {};
    state = AsyncData({...current, tipo: value});
  }

  /// Scarica il file risultante dal job [jobId] come byte array.
  Future<List<int>> scarica(String jobId) => _repo.scarica(jobId);
}

/// Provider per la generazione parallela di tutti e 3 i tipi di export.
final exportAllProvider = AsyncNotifierProvider<ExportAllNotifier,
    Map<TipoExport, AsyncValue<ExportJobStatusResponse?>>>(
  ExportAllNotifier.new,
);
