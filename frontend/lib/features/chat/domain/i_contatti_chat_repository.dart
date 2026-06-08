import 'package:frontend/shared/models/response/utente_ridotto_response.dart';

/// Contratto per il recupero dei contatti disponibili per la chat.
///
/// Il backend filtra automaticamente i contatti in base al ruolo
/// dell'utente autenticato (GET /api/users/contatti-chat).
abstract class IContattiChatRepository {
  /// Restituisce gli utenti con cui il chiamante può aprire una chat.
  ///
  /// La lista è filtrata per ruolo dal backend: nessun filtro client-side necessario.
  Future<List<UtenteRidottoResponse>> getContattiChat();
}
