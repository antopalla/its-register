import 'package:frontend/shared/models/request/diario_bordo_request.dart';
import 'package:frontend/shared/models/request/valida_diario_bordo_request.dart';
import 'package:frontend/shared/models/response/diario_bordo_response.dart';
import 'package:frontend/shared/models/response/tutor_az_diario_entry_response.dart';

/// Contratto per la gestione del diario di bordo stage (Anno 2).
abstract class IDiarioBordoRepository {
  /// Inserisce una voce giornaliera nel diario di bordo (solo Studente Anno 2).
  ///
  /// [stageId] è l'identificativo dello stage a cui appartiene la voce.
  /// [request] deve contenere data e attività svolta.
  Future<DiarioBordoResponse> inserisci(
    int stageId,
    DiarioBordoRequest request,
  );

  /// Restituisce le voci del diario dello studente corrente per uno stage.
  ///
  /// [stageId] è l'identificativo dello stage.
  Future<List<DiarioBordoResponse>> ottieniMio(int stageId);

  /// Restituisce le voci del diario consultabili dal Tutor Aziendale per stage.
  Future<List<TutorAzDiarioEntryResponse>> ottieniPerTutorAziendale(
    int stageId,
  );

  /// Valida una voce del diario con osservazioni (solo TutorAziendale).
  ///
  /// [id] è l'identificativo della voce da validare.
  /// [request] deve contenere l'esito della validazione e le osservazioni.
  Future<DiarioBordoResponse> valida(int id, ValidaDiarioBordoRequest request);
}
