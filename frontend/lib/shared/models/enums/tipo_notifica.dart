import 'package:json_annotation/json_annotation.dart';

/// Tipo di notifica push ricevuta via WebSocket o REST /api/notifiche.
/// Ogni tipo corrisponde a un comportamento UI specifico (badge, SnackBar, banner).
enum TipoNotifica {
  @JsonValue('NUOVA_CIRCOLARE')
  nuovaCircolare,
  @JsonValue('VOTO_PUBBLICATO')
  votoPubblicato,
  @JsonValue('DIARIO_VALIDATO')
  diarioValidato,
  @JsonValue('ASSENZA_REGISTRATA')
  assenzaRegistrata,
  @JsonValue('SOGLIA_ASSENZE_SUPERATA')
  sogliaAssenzesSuperata,
  @JsonValue('LEZIONE_IMMINENTE')
  lezioneImminente,
  @JsonValue('DIARIO_DA_COMPILARE')
  diaroDaCompilare,
  @JsonValue('RESET_PASSWORD_RICHIESTO')
  resetPasswordRichiesto,
  @JsonValue('NUOVO_MESSAGGIO')
  nuovoMessaggio,
}
