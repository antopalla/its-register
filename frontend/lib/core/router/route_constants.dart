/// Costanti per tutte le route dell'applicazione.
class RouteConstants {
  RouteConstants._();

  // --- Auth (route pubbliche o bloccanti) ---
  static const String login = '/login';
  static const String primoAccesso = '/primo-accesso';
  static const String passwordDimenticata = '/password-dimenticata';
  static const String profilo = '/profilo';

  // --- Admin ---
  static const String adminDashboard = '/admin';
  static const String adminUtenti = '/admin/utenti';
  static const String adminNuovoUtente = '/admin/utenti/nuovo';
  static const String adminImport = '/admin/import';
  static const String adminResetPassword = '/admin/reset-password';
  static const String adminAziende = '/admin/aziende';

  /// Route pattern per il dettaglio di un'azienda (con path param :id).
  static const String adminAziendaDetailPattern = '/admin/aziende/:id';

  /// Genera la route per il dettaglio dell'azienda [aziendaId].
  static String adminAziendaDetail(int aziendaId) =>
      '/admin/aziende/$aziendaId';

  static const String adminFinanziamenti = '/admin/finanziamenti';
  static const String adminEdizioni = '/admin/edizioni';

  /// Route pattern per il dettaglio di un'edizione (con path param :id).
  static const String adminEdizioneDetailPattern = '/admin/edizioni/:id';

  /// Route pattern per le sottoschermate del dettaglio edizione.
  static const String adminEdizionePanoramicaPattern =
      '/admin/edizioni/:id/panoramica';
  static const String adminEdizioneStudentiPattern =
      '/admin/edizioni/:id/studenti';
  static const String adminEdizioneDocentiPattern =
      '/admin/edizioni/:id/docenti';

  /// Genera la route per il dettaglio dell'edizione [edizioneId].
  static String adminEdizioneDetail(int edizioneId) =>
      '/admin/edizioni/$edizioneId';

  /// Genera le route per le sottoschermate dell'edizione [edizioneId].
  static String adminEdizionePanoramica(int edizioneId) =>
      '/admin/edizioni/$edizioneId/panoramica';
  static String adminEdizioneStudenti(int edizioneId) =>
      '/admin/edizioni/$edizioneId/studenti';
  static String adminEdizioneDocenti(int edizioneId) =>
      '/admin/edizioni/$edizioneId/docenti';
  static const String adminCalendario = '/admin/calendario';
  static const String adminModuli = '/admin/moduli';
  static const String adminExport = '/admin/export';
  static const String adminCircolari = '/admin/circolari';
  // --- Tutor ---
  static const String tutorDashboard = '/tutor';
  static const String tutorCalendario = '/tutor/calendario';
  static const String tutorRegistro = '/tutor/registro';
  static const String tutorCircolari = '/tutor/circolari';
  static const String tutorStudenti = '/tutor/studenti';
  static const String tutorDocumenti = '/tutor/documenti';

  // --- Tutor Aziendale ---
  static const String tutorAzDashboard = '/tutor-aziendale';
  static const String tutorAzStage = '/tutor-aziendale/stage';
  static const String tutorAzDiario = '/tutor-aziendale/diario';
  static const String tutorAzStorico = '/tutor-aziendale/storico';
  static const String tutorAzStageDetailPattern = '/tutor-aziendale/stage/:id';
  static const String tutorAzDiarioStagePattern = '/tutor-aziendale/diario/:id';

  static String tutorAzStageDetail(int stageId) => '$tutorAzStage/$stageId';
  static String tutorAzDiarioStage(int stageId) => '$tutorAzDiario/$stageId';

  // --- Docente ---
  static const String docenteDashboard = '/docente';
  static const String docenteLezioni = '/docente/lezioni';
  static const String docenteValutazioni = '/docente/valutazioni';
  static const String docenteCircolari = '/docente/circolari';
  static const String docenteGestioneLezionePattern = '/docente/lezione/:id';
  static const String docenteLegacyVotiModuloPattern =
      '/docente/modulo/:id/voti';
  static const String docenteChiusuraModuloPattern =
      '/docente/modulo/:id/chiusura';

  static String docenteGestioneLezione(int lezioneId) =>
      '/docente/lezione/$lezioneId';
  static String docenteLegacyVotiModulo(int moduloId) =>
      '/docente/modulo/$moduloId/voti';

  /// Route pattern per la scheda valutazione studente (con path param :moduloId/:edizioneId).
  static const String docenteValutazioniSchedaStudentePattern =
      '/docente/valutazioni/:moduloId/:edizioneId';

  /// Genera la route per la scheda valutazione studente di un modulo/edizione.
  static String docenteSchedaStudente(int moduloId, int edizioneId) =>
      '/docente/valutazioni/$moduloId/$edizioneId';

  static const String docenteSchedaAula = '/docente/scheda-aula';

  /// Route pattern per la scheda valutazione aula (con path param :moduloId/:edizioneId).
  static const String docenteSchedaAulaPattern =
      '/docente/scheda-aula/:moduloId/:edizioneId';

  /// Genera la route per la scheda valutazione aula di un modulo/edizione.
  static String docenteSchedaAulaDettaglio(int moduloId, int edizioneId) =>
      '/docente/scheda-aula/$moduloId/$edizioneId';

  // --- Studente ---
  static const String studenteDashboard = '/studente';
  static const String studenteLezioni = '/studente/lezioni';
  static const String studenteVoti = '/studente/voti';
  static const String studenteCircolari = '/studente/circolari';
  static const String studentePresenze = '/studente/presenze';
  static const String studenteStage = '/studente/stage';

  // --- Condivise (tutti i ruoli autenticati) ---
  static const String chat = '/chat';

  /// Route per la creazione di un nuovo gruppo chat (full-screen, esce dallo shell).
  static const String chatNuovoGruppo = '/chat/nuovo-gruppo';

  /// Route per la creazione di una nuova chat diretta (full-screen, esce dallo shell).
  static const String chatNuovaDiretta = '/chat/nuova-diretta';

  static const String notifiche = '/notifiche';

  // --- Parametri di route (nomi path param) ---
  static const String paramId = ':id';
  static const String paramJobId = ':jobId';
  static const String paramConversazioneId = ':conversazioneId';

  /// Restituisce la route della dashboard per il ruolo indicato.
  ///
  /// Usato dal redirect guard dopo il login e dal logout forzato.
  static String dashboardPerRuolo(String ruolo) => switch (ruolo) {
    'ADMIN' => adminDashboard,
    'TUTOR' => tutorDashboard,
    'TUTOR_AZ' => tutorAzDashboard,
    'DOCENTE' => docenteDashboard,
    'STUDENTE' => studenteDashboard,
    _ => login,
  };

  /// Controlla se il ruolo è autorizzato per la route indicata.
  ///
  /// Il guard esegue questo controllo: i Widget non devono farlo.
  static bool isRuoloAuthorized(String? ruolo, String path) {
    // Route condivise: qualsiasi ruolo autenticato
    if (path.startsWith('/chat') ||
        path.startsWith('/notifiche') ||
        path == profilo ||
        path == primoAccesso) {
      return true;
    }

    return switch (ruolo) {
      'ADMIN' => path.startsWith('/admin'),
      'TUTOR' =>
        path.startsWith('/tutor') && !path.startsWith('/tutor-aziendale'),
      'TUTOR_AZ' => path.startsWith('/tutor-aziendale'),
      'DOCENTE' => path.startsWith('/docente'),
      'STUDENTE' => path.startsWith('/studente'),
      _ => false,
    };
  }
}
