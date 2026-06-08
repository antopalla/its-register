import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// ignore_for_file: unused_element, unused_field
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/shared/widgets/role_aware_web_shell.dart';
import 'package:frontend/features/auth/presentation/login_screen.dart';
import 'package:frontend/features/auth/presentation/primo_accesso_screen.dart';
import 'package:frontend/features/auth/presentation/cambio_password_screen.dart';
import 'package:frontend/features/auth/presentation/password_dimenticata_screen.dart';
import 'package:frontend/features/admin/presentation/admin_dashboard.dart';
import 'package:frontend/features/admin/presentation/gestione_utenti_screen.dart';
import 'package:frontend/features/admin/presentation/utente_form_screen.dart';
import 'package:frontend/features/admin/presentation/import_massivo_screen.dart';
import 'package:frontend/features/admin/presentation/reset_password_screen.dart';
import 'package:frontend/features/admin/presentation/gestione_aziende_screen.dart';
import 'package:frontend/features/admin/presentation/gestione_finanziamenti_screen.dart';
import 'package:frontend/features/admin/presentation/edizione_detail_screen.dart';
import 'package:frontend/features/admin/presentation/gestione_edizioni_screen.dart';
import 'package:frontend/features/admin/presentation/gestione_moduli_screen.dart';
import 'package:frontend/features/admin/presentation/export_screen.dart';
import 'package:frontend/features/admin/presentation/circolari_admin_screen.dart';
import 'package:frontend/features/presenze/presentation/tutor_dashboard.dart';
import 'package:frontend/features/presenze/presentation/firma_lezione_screen.dart';
import 'package:frontend/features/presenze/presentation/registro_presenze_screen.dart';
import 'package:frontend/features/calendario/presentation/calendario_tutor_screen.dart';
import 'package:frontend/features/circolari/presentation/circolari_docente_screen.dart';
import 'package:frontend/features/circolari/presentation/circolari_tutor_screen.dart';
import 'package:frontend/features/documenti/presentation/file_share_screen.dart';
import 'package:frontend/features/stage/presentation/tutor_az_dashboard.dart';
import 'package:frontend/features/stage/presentation/dettaglio_stage_screen.dart';
import 'package:frontend/features/stage/presentation/diario_bordo_valida_screen.dart';
import 'package:frontend/features/stage/presentation/tutor_az_diario_screen.dart';
import 'package:frontend/features/stage/presentation/tutor_az_stage_list_screen.dart';
import 'package:frontend/features/stage/presentation/tutor_az_storico_screen.dart';
import 'package:frontend/features/voti/presentation/docente_dashboard.dart';
import 'package:frontend/features/voti/presentation/docente_lezioni_screen.dart';
import 'package:frontend/features/voti/presentation/docente_valutazioni_screen.dart';
import 'package:frontend/features/voti/presentation/scheda_valutazione_studente_screen.dart';
import 'package:frontend/features/voti/presentation/scheda_aula_moduli_screen.dart';
import 'package:frontend/features/voti/presentation/scheda_valutazione_aula_screen.dart';
import 'package:frontend/features/voti/presentation/gestione_lezione_screen.dart';
import 'package:frontend/features/voti/presentation/documenti_chiusura_screen.dart';
import 'package:frontend/features/presenze/presentation/studente_dashboard.dart';
import 'package:frontend/features/presenze/presentation/lezioni_materiali_screen.dart';
import 'package:frontend/features/voti/presentation/miei_voti_screen.dart';
import 'package:frontend/features/circolari/presentation/circolari_studente_screen.dart';
import 'package:frontend/features/presenze/presentation/mie_presenze_screen.dart';
import 'package:frontend/features/stage/presentation/stage_diario_screen.dart';
import 'package:frontend/features/chat/presentation/chat_shell_screen.dart';
import 'package:frontend/features/chat/presentation/nuovo_gruppo_screen.dart';
import 'package:frontend/features/chat/presentation/nuova_diretta_screen.dart';
import 'package:frontend/features/notifiche/presentation/centro_notifiche_screen.dart';
import 'package:frontend/features/admin/presentation/azienda_detail_screen.dart';
import 'package:frontend/shared/widgets/docente_route_scope_error.dart';

// Chiavi navigator per i branch: una per ruolo, una radice per le route full-screen.
final _rootNavKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _adminNavKey = GlobalKey<NavigatorState>(debugLabel: 'admin');
final _tutorNavKey = GlobalKey<NavigatorState>(debugLabel: 'tutor');
final _tutorAzNavKey = GlobalKey<NavigatorState>(debugLabel: 'tutorAz');
final _docenteNavKey = GlobalKey<NavigatorState>(debugLabel: 'docente');
final _studenteNavKey = GlobalKey<NavigatorState>(debugLabel: 'studente');

/// Indici costanti per le branch di StatefulShellRoute.indexedStack.
///
/// Usare sempre queste costanti invece di literal int nelle chiamate goBranch().
abstract final class _BranchIndex {
  static const int admin = 0;
  static const int tutor = 1;
  static const int tutorAz = 2;
  static const int docente = 3;
  static const int studente = 4;
}

/// Configurazione GoRouter con redirect guard per autenticazione,
/// ruolo utente e cambio password obbligatorio (mustChangePassword).
///
/// Il router viene creato tramite [AppRouter.create] e passato al widget
/// MaterialApp.router. L'istanza definitiva è gestita dal routerProvider
/// Riverpod che inietta le callback di stato auth.
class AppRouter {
  AppRouter._();

  /// Crea il GoRouter con il redirect guard completo.
  ///
  /// I parametri di stato auth vengono passati come callback per
  /// disaccoppiare il router dalla dipendenza diretta su AuthState/authProvider.
  /// Il wiring con Riverpod avviene nel routerProvider.
  static GoRouter create({
    required Listenable refreshListenable,
    required bool Function() isAuthenticated,
    required bool Function() mustChangePassword,
    required String? Function() ruolo,
    required List<RouteBase> routes,
  }) {
    return GoRouter(
      navigatorKey: _rootNavKey,
      initialLocation: RouteConstants.login,
      refreshListenable: refreshListenable,
      redirect: (BuildContext context, GoRouterState state) {
        final auth = isAuthenticated();
        final mustChange = mustChangePassword();
        final role = ruolo();
        final path = state.uri.path;

        final isPublicRoute =
            path == RouteConstants.login ||
            path == RouteConstants.passwordDimenticata;

        // 1. Utente non autenticato: reindirizza al login
        if (!auth) {
          return isPublicRoute ? null : RouteConstants.login;
        }

        // 2. Autenticato su route pubblica (login/password dimenticata): reindirizza alla dashboard
        if (isPublicRoute) {
          return RouteConstants.dashboardPerRuolo(role ?? '');
        }

        // 3. mustChangePassword=true: reindirizza alla route bloccante /primo-accesso
        if (mustChange && path != RouteConstants.primoAccesso) {
          return RouteConstants.primoAccesso;
        }

        // 3b. Su /primo-accesso ma mustChangePassword=false: reindirizza alla dashboard
        // (utente ha appena completato il primo accesso)
        if (!mustChange && path == RouteConstants.primoAccesso) {
          return RouteConstants.dashboardPerRuolo(role ?? '');
        }

        // 4. Ruolo non autorizzato per questa route: reindirizza alla dashboard del ruolo
        if (!RouteConstants.isRuoloAuthorized(role, path)) {
          return RouteConstants.dashboardPerRuolo(role ?? '');
        }

        // 5. Navigazione consentita
        return null;
      },
      routes: routes,
    );
  }

  /// Restituisce la lista completa delle route dell'applicazione.
  ///
  /// Struttura: route auth/full-screen come sibling piatti con
  /// [parentNavigatorKey] = [_rootNavKey], poi [StatefulShellRoute.indexedStack]
  /// con 5 branch per ruolo (ADMIN=0, TUTOR=1, TUTOR_AZ=2, DOCENTE=3, STUDENTE=4).
  /// Il builder dello shell è RoleAwareWebShell.
  static List<RouteBase> buildRoutes() {
    return [
      // --- Auth routes (non richiedono shell, nessun parentNavigatorKey) ---
      GoRoute(
        path: RouteConstants.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteConstants.primoAccesso,
        builder: (context, state) => const PrimoAccessoScreen(),
      ),
      GoRoute(
        path: RouteConstants.passwordDimenticata,
        builder: (context, state) => const PasswordDimenticataScreen(),
      ),

      // --- Full-screen routes (escono dallo shell con parentNavigatorKey) ---
      GoRoute(
        path: RouteConstants.profilo,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => const CambioPasswordScreen(),
      ),
      GoRoute(
        path: RouteConstants.adminNuovoUtente,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => const UtenteFormScreen(),
      ),
      GoRoute(
        path: '/admin/utenti/:id',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => UtenteFormScreen(
          utenteId: int.tryParse(state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: '/admin/edizioni/:id',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) {
          final edizioneId = int.parse(state.pathParameters['id'] ?? '0');
          final edizioneName =
              state.uri.queryParameters['nome'] ?? 'Dettaglio Edizione';
          return EdizioneDetailScreen(
            edizioneId: edizioneId,
            edizioneName: edizioneName,
          );
        },
      ),
      GoRoute(
        path: '/admin/edizioni/:id/panoramica',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) {
          final edizioneId = int.parse(state.pathParameters['id'] ?? '0');
          final edizioneName = state.uri.queryParameters['nome'] ?? 'Edizione';
          return EdizionePanoramicaScreen(
            edizioneId: edizioneId,
            edizioneName: edizioneName,
          );
        },
      ),
      GoRoute(
        path: '/admin/edizioni/:id/studenti',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) {
          final edizioneId = int.parse(state.pathParameters['id'] ?? '0');
          final edizioneName = state.uri.queryParameters['nome'] ?? 'Edizione';
          return EdizioneStudentiScreen(
            edizioneId: edizioneId,
            edizioneName: edizioneName,
          );
        },
      ),
      GoRoute(
        path: '/admin/edizioni/:id/docenti',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) {
          final edizioneId = int.parse(state.pathParameters['id'] ?? '0');
          final edizioneName = state.uri.queryParameters['nome'] ?? 'Edizione';
          return EdizioneDocentiScreen(
            edizioneId: edizioneId,
            edizioneName: edizioneName,
          );
        },
      ),
      GoRoute(
        path: RouteConstants.adminAziendaDetailPattern,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) {
          final aziendaId = int.parse(state.pathParameters['id'] ?? '0');
          final ragioneSociale =
              state.uri.queryParameters['nome'] ?? 'Dettaglio Azienda';
          return AziendaDetailScreen(
            aziendaId: aziendaId,
            ragioneSociale: ragioneSociale,
          );
        },
      ),
      GoRoute(
        path: '/tutor/lezione/:id/firma',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => FirmaLezioneScreen(
          lezioneId: int.parse(state.pathParameters['id'] ?? '0'),
        ),
      ),
      GoRoute(
        path: '/chat/nuovo-gruppo',
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => const NuovoGruppoScreen(),
      ),
      GoRoute(
        path: RouteConstants.chatNuovaDiretta,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => const NuovaDirettaScreen(),
      ),
      GoRoute(
        path: RouteConstants.notifiche,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => const CentroNotificheScreen(),
      ),
      GoRoute(
        path: RouteConstants.tutorAzStageDetailPattern,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => DettaglioStageScreen(
          stageId: int.parse(state.pathParameters['id'] ?? '0'),
        ),
      ),
      GoRoute(
        path: RouteConstants.tutorAzDiarioStagePattern,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => DiarioBordoValidaScreen(
          stageId: int.parse(state.pathParameters['id'] ?? '0'),
        ),
      ),
      GoRoute(
        path: RouteConstants.docenteGestioneLezionePattern,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => GestioneLezioneScreen(
          lezioneId: int.parse(state.pathParameters['id'] ?? '0'),
        ),
      ),
      GoRoute(
        path: RouteConstants.docenteLegacyVotiModuloPattern,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => const DocenteRouteScopeError.legacyVoti(),
      ),
      GoRoute(
        path: RouteConstants.docenteChiusuraModuloPattern,
        parentNavigatorKey: _rootNavKey,
        builder: (context, state) => DocumentiChiusuraScreen(
          moduloId: int.parse(state.pathParameters['id'] ?? '0'),
          edizioneId: int.parse(state.uri.queryParameters['edizioneId'] ?? '0'),
        ),
      ),

      // --- StatefulShellRoute: route principali con shell di navigazione ---
      // ignore: prefer_const_constructors
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            RoleAwareWebShell(navigationShell: navigationShell),
        branches: [
          // Branch 0: ADMIN
          StatefulShellBranch(
            navigatorKey: _adminNavKey,
            routes: [
              GoRoute(
                path: RouteConstants.adminDashboard,
                builder: (context, state) => const AdminDashboard(),
              ),
              GoRoute(
                path: RouteConstants.adminUtenti,
                builder: (context, state) => const GestioneUtentiScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminEdizioni,
                builder: (context, state) => const GestioneEdizioniScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminCalendario,
                builder: (context, state) => const CalendarioTutorScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminAziende,
                builder: (context, state) => const GestioneAziendeScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminExport,
                builder: (context, state) => const ExportScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminModuli,
                builder: (context, state) => const GestioneModuliScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminFinanziamenti,
                builder: (context, state) =>
                    const GestioneFinanziamentiScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminResetPassword,
                builder: (context, state) => const ResetPasswordScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminCircolari,
                builder: (context, state) => const CircolariAdminScreen(),
              ),
              GoRoute(
                path: RouteConstants.chat,
                builder: (context, state) => const ChatShellScreen(),
              ),
              GoRoute(
                path: RouteConstants.adminImport,
                builder: (context, state) => const ImportMassivoScreen(),
              ),
            ],
          ),

          // Branch 1: TUTOR
          StatefulShellBranch(
            navigatorKey: _tutorNavKey,
            routes: [
              GoRoute(
                path: RouteConstants.tutorDashboard,
                builder: (context, state) => const TutorDashboard(),
              ),
              GoRoute(
                path: RouteConstants.tutorCalendario,
                builder: (context, state) => const CalendarioTutorScreen(),
              ),
              GoRoute(
                path: RouteConstants.tutorRegistro,
                builder: (context, state) => const RegistroPresenzeScreen(),
              ),
              GoRoute(
                path: RouteConstants.tutorCircolari,
                builder: (context, state) => const CircolariTutorScreen(),
              ),
              GoRoute(
                path: RouteConstants.tutorDocumenti,
                builder: (context, state) => FileShareScreen(
                  initialLezioneId: int.tryParse(
                    state.uri.queryParameters['lezioneId'] ?? '',
                  ),
                ),
              ),
              GoRoute(
                path: RouteConstants.chat,
                builder: (context, state) => const ChatShellScreen(),
              ),
            ],
          ),

          // Branch 2: TUTOR_AZ
          StatefulShellBranch(
            navigatorKey: _tutorAzNavKey,
            routes: [
              GoRoute(
                path: RouteConstants.tutorAzDashboard,
                builder: (context, state) => const TutorAzDashboard(),
              ),
              GoRoute(
                path: RouteConstants.tutorAzStage,
                builder: (context, state) => const TutorAzStageListScreen(),
              ),
              GoRoute(
                path: RouteConstants.tutorAzDiario,
                builder: (context, state) => const TutorAzDiarioScreen(),
              ),
              GoRoute(
                path: RouteConstants.tutorAzStorico,
                builder: (context, state) => const TutorAzStoricoScreen(),
              ),
              GoRoute(
                path: RouteConstants.chat,
                builder: (context, state) => const ChatShellScreen(),
              ),
            ],
          ),

          // Branch 3: DOCENTE
          StatefulShellBranch(
            navigatorKey: _docenteNavKey,
            routes: [
              GoRoute(
                path: RouteConstants.docenteDashboard,
                builder: (context, state) => const DocenteDashboard(),
              ),
              GoRoute(
                path: RouteConstants.docenteLezioni,
                builder: (context, state) => const DocenteLezioniScreen(),
              ),
              GoRoute(
                path: RouteConstants.docenteValutazioni,
                builder: (context, state) => const DocenteValutazioniScreen(),
              ),
              GoRoute(
                path: RouteConstants.docenteCircolari,
                builder: (context, state) => const CircolariDocenteScreen(),
              ),
              GoRoute(
                path: RouteConstants.docenteValutazioniSchedaStudentePattern,
                builder: (context, state) {
                  final moduloId = int.parse(state.pathParameters['moduloId']!);
                  final edizioneId = int.parse(
                    state.pathParameters['edizioneId']!,
                  );
                  return SchedaValutazioneStudenteScreen(
                    moduloId: moduloId,
                    edizioneId: edizioneId,
                  );
                },
              ),
              GoRoute(
                path: RouteConstants.docenteSchedaAula,
                builder: (context, state) => const SchedaAulaModuliScreen(),
              ),
              GoRoute(
                path: RouteConstants.docenteSchedaAulaPattern,
                builder: (context, state) {
                  final moduloId = int.parse(state.pathParameters['moduloId']!);
                  final edizioneId = int.parse(
                    state.pathParameters['edizioneId']!,
                  );
                  return SchedaValutazioneAulaScreen(
                    moduloId: moduloId,
                    edizioneId: edizioneId,
                  );
                },
              ),
              GoRoute(
                path: RouteConstants.chat,
                builder: (context, state) => const ChatShellScreen(),
              ),
            ],
          ),

          // Branch 4: STUDENTE
          StatefulShellBranch(
            navigatorKey: _studenteNavKey,
            routes: [
              GoRoute(
                path: RouteConstants.studenteDashboard,
                builder: (context, state) => const StudenteDashboard(),
              ),
              GoRoute(
                path: RouteConstants.studenteLezioni,
                builder: (context, state) => const LezioniMaterialiScreen(),
              ),
              GoRoute(
                path: RouteConstants.studenteVoti,
                builder: (context, state) => const MieiVotiScreen(),
              ),
              GoRoute(
                path: RouteConstants.studentePresenze,
                builder: (context, state) => const MiePresenzeScreen(),
              ),
              GoRoute(
                path: RouteConstants.studenteCircolari,
                builder: (context, state) => const CircolariStudenteScreen(),
              ),
              GoRoute(
                path: RouteConstants.studenteStage,
                builder: (context, state) => const StageDiarioScreen(),
              ),
              GoRoute(
                path: RouteConstants.chat,
                builder: (context, state) => const ChatShellScreen(),
              ),
            ],
          ),
        ],
      ),
    ];
  }
}
