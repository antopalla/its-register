/// Costanti per tutti gli endpoint REST del backend.
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080',
  );
  static const String wsUrl = String.fromEnvironment(
    'WS_URL',
    defaultValue: 'ws://localhost:8080/ws',
  );

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Auth
  static const String login = '/api/auth/login';
  static const String refresh = '/api/auth/refresh';
  static const String logout = '/api/auth/logout';
  static const String primoAccesso = '/api/auth/primo-accesso';
  static const String cambiaPassword = '/api/auth/cambia-password';
  static const String passwordDimenticata = '/api/auth/password-dimenticata';

  // Admin
  static const String resetPassword = '/api/admin/reset-password';

  // Utenti
  static const String utenti = '/api/users';
  static const String importUtenti = '/api/users/import';

  /// URL base per il download ZIP credenziali post-import (append /{jobId}).
  static const String importZip = '/api/users/import/zip';

  /// Contatti disponibili per la chat: filtra per ruolo del chiamante.
  static const String contattiChat = '/api/users/contatti-chat';

  // Aziende
  static const String aziende = '/api/aziende';

  /// Restituisce il dettaglio di un'azienda (tutor + stage).
  static String aziendaDettaglio(int id) => '$aziende/$id/dettaglio';

  // Finanziamenti
  static const String finanziamenti = '/api/finanziamenti';

  // Edizioni
  static const String edizioni = '/api/edizioni';
  static String edizioneModuli(int id) => '/api/edizioni/$id/moduli';
  static String edizioneIscrizioni(int id) => '/api/edizioni/$id/iscrizioni';

  /// URL per le assegnazioni docente-modulo di un'edizione.
  static String edizioneAssignments(int edizioneId) =>
      '$edizioni/$edizioneId/assignments';

  /// URL per aggiornare le ore di una specifica assegnazione docente-modulo.
  static String edizioneAssignment(int edizioneId, int assignmentId) =>
      '$edizioni/$edizioneId/assignments/$assignmentId';

  /// URL per gli studenti iscritti a un'edizione.
  static String edizioneStudenti(int edizioneId) =>
      '$edizioni/$edizioneId/studenti';

  /// URL per i docenti assegnati a un'edizione con totale ore.
  static String edizioneDocenti(int edizioneId) =>
      '$edizioni/$edizioneId/docenti';

  // Iscrizioni
  static const String iscrizioni = '/api/iscrizioni';

  // Moduli
  static const String moduli = '/api/moduli';

  /// Genera la route per il gate di valutazione di un modulo/edizione.
  static String moduloGate(int id, int edizioneId) =>
      '/api/moduli/$id/valutazione-gate?edizioneId=$edizioneId';

  /// Genera la route per l'anteprima della scheda valutazione aula di un modulo/edizione.
  static String moduloAulaPreview(int id, int edizioneId) =>
      '/api/moduli/$id/valutazione-aula-preview?edizioneId=$edizioneId';

  /// Genera la route per il download del PDF della scheda di valutazione di un singolo studente.
  static String moduloSchedaStudentePdf(
    int id,
    int edizioneId,
    int studenteId,
  ) =>
      '/api/moduli/$id/scheda-studente-pdf?edizioneId=$edizioneId&studenteId=$studenteId';

  // Lezioni
  static const String lezioni = '/api/lezioni';
  static const String lezioniMie = '/api/lezioni/mie';

  /// Endpoint statistiche lezioni per stato (solo ADMIN).
  static const String lezioniStats = '/api/lezioni/stats';

  /// Endpoint assenze per una singola lezione: accessibile a TUTOR/ADMIN.
  static String lezioniAssenze(int lezioneId) => '/api/lezioni/$lezioneId/assenze';

  // Stage
  static const String stage = '/api/stage';
  static String stageDettaglio(int stageId) => '$stage/$stageId/dettaglio';
  static String stagePresenze(int stageId) => '$stage/$stageId/presenze';
  static const String stageTutorAzDashboard =
      '/api/stage/tutor-aziendale/dashboard';

  // Diario di bordo
  static const String diarioBordo = '/api/diario-bordo';
  static const String diarioBordoTutorAziendale =
      '/api/diario-bordo/tutor-aziendale';

  // Circolari
  static const String circolari = '/api/circolari';

  // Conversazioni
  static const String conversazioni = '/api/conversazioni';

  // Documenti
  static const String documenti = '/api/documenti';

  /// URL per i documenti allegati a una specifica lezione.
  static String documentiPerLezione(int lezioneId) =>
      '$documenti/lezione/$lezioneId';

  /// URL per i materiali DISPONIBILI di una lezione: accessibile a STUDENTE.
  static String materialiLezione(int lezioneId) =>
      '$documenti/lezione/$lezioneId/materiali';

  // Voti
  static const String voti = '/api/voti';

  // Export
  static const String exports = '/api/exports';

  // Notifiche
  static const String notifiche = '/api/notifiche';

  // WebSocket STOMP destinations
  static const String wsChatSend = '/app/chat.send';
  static const String wsChatStorico = '/app/chat.storico';
  static const String wsTopicChat = '/topic/chat';
  static const String wsQueueStorico = '/user/queue/storico';
  static const String wsQueueNotifiche = '/user/queue/notifiche';
  static const String wsQueueErrors = '/user/queue/errors';

  /// Destinazione @SubscribeMapping per il caricamento iniziale dello storico.
  ///
  /// Il client si sottoscrive a questa destinazione e il server risponde
  /// DURANTE lo stesso processing del frame SUBSCRIBE (bypassando il broker).
  static String wsStoricoIniziale(int conversazioneId) =>
      '/app/chat/storico/$conversazioneId';

  /// Topic STOMP su cui il backend pubblica la notifica di completamento
  /// di un singolo job di export (stato DONE o ERROR).
  ///
  /// Solo il client che ha avviato l'export conosce il jobId e si sottoscrive a questo topic.
  static String wsTopicExport(String jobId) => '/topic/export/$jobId';
}
