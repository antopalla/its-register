import 'package:file_picker/file_picker.dart';
import 'package:frontend/shared/models/response/documento_response.dart';

/// Contratto per la gestione dei documenti (materiali didattici e chiusura modulo).
abstract class IDocumentoRepository {
  /// Carica un file associato a una lezione o modulo (Tutor/Docente).
  ///
  /// [lezioneId] o [moduloId] devono essere forniti (almeno uno).
  /// [onProgress] callback opzionale per il progresso in byte inviati/totali.
  Future<DocumentoResponse> upload({
    required PlatformFile file,
    int? lezioneId,
    int? moduloId,
    void Function(int sent, int total)? onProgress,
  });

  /// Scarica il contenuto di un documento [id] come byte array.
  ///
  /// [onProgress] callback opzionale per il progresso in byte ricevuti/totali.
  Future<List<int>> scarica(
    int id, {
    void Function(int received, int total)? onProgress,
  });

  /// Elimina il documento [id].
  Future<void> elimina(int id);

  /// Restituisce i documenti allegati a una lezione [lezioneId].
  ///
  /// Usato dal GestioneLezioneScreen per precaricare i materiali esistenti all'apertura.
  Future<List<DocumentoResponse>> ottieniPerLezione(int lezioneId);

  /// Restituisce i soli documenti DISPONIBILI di una lezione [lezioneId].
  ///
  /// Endpoint accessibile a STUDENTE: usato da LezioniMaterialiScreen.
  Future<List<DocumentoResponse>> ottieniMaterialiLezione(int lezioneId);
}
