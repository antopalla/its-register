import 'package:frontend/shared/models/request/export_request.dart';
import 'package:frontend/shared/models/response/export_job_response.dart';
import 'package:frontend/shared/models/response/export_job_status_response.dart';

/// Contratto per la gestione dei job di export asincroni (solo Admin).
abstract class IExportRepository {
  /// Avvia un job di export e restituisce il jobId.
  ///
  /// Dopo aver ricevuto il jobId, il chiamante si iscrive al topic STOMP
  /// [ApiConstants.wsTopicExport] per ricevere la notifica push di completamento.
  /// [request] deve contenere il tipo di export e i parametri di filtraggio.
  Future<ExportJobResponse> avvia(ExportRequest request);

  /// Restituisce lo stato corrente del job [jobId] tramite REST.
  ///
  /// Usato come fallback una-tantum al reconnect WebSocket, non come polling
  /// periodico: la notifica push STOMP è il canale principale di aggiornamento.
  Future<ExportJobStatusResponse> ottieniStato(String jobId);

  /// Scarica il file generato quando lo stato del job [jobId] è DONE.
  ///
  /// Restituisce il contenuto del file come byte array.
  Future<List<int>> scarica(String jobId);
}
