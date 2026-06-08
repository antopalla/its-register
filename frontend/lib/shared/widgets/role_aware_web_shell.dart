import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/chat/domain/conversazioni_provider.dart';
import 'package:frontend/features/notifiche/domain/notifiche_provider.dart';
import 'package:frontend/shared/widgets/notifica_badge.dart';
import 'package:frontend/shared/widgets/web_sidebar.dart';

// Navigazione ADMIN: 12 voci flat (dashboard + 5 originali + 6 da PopupMenuButton)
const _navAdmin = <WebSidebarItem>[
  WebSidebarItem(
    route: RouteConstants.adminDashboard,
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    iconSelected: Icons.dashboard,
    titolo: 'Dashboard Admin',
  ),
  WebSidebarItem(
    route: RouteConstants.adminUtenti,
    label: 'Utenti',
    icon: Icons.people_outlined,
    iconSelected: Icons.people,
    titolo: 'Gestione Utenti',
  ),
  WebSidebarItem(
    route: RouteConstants.adminEdizioni,
    label: 'Edizioni',
    icon: Icons.school_outlined,
    iconSelected: Icons.school,
    titolo: 'Gestione Edizioni',
  ),
  WebSidebarItem(
    route: RouteConstants.adminCalendario,
    label: 'Calendario',
    icon: Icons.calendar_month_outlined,
    iconSelected: Icons.calendar_month,
    titolo: 'Calendario',
  ),
  WebSidebarItem(
    route: RouteConstants.adminAziende,
    label: 'Aziende',
    icon: Icons.business_outlined,
    iconSelected: Icons.business,
    titolo: 'Gestione Aziende',
  ),
  WebSidebarItem(
    route: RouteConstants.adminExport,
    label: 'Export',
    icon: Icons.download_outlined,
    iconSelected: Icons.download,
    titolo: 'Export',
  ),
  WebSidebarItem(
    route: RouteConstants.adminModuli,
    label: 'Moduli',
    icon: Icons.library_books_outlined,
    iconSelected: Icons.library_books,
    titolo: 'Gestione Moduli',
  ),
  WebSidebarItem(
    route: RouteConstants.adminFinanziamenti,
    label: 'Finanziamenti',
    icon: Icons.euro_outlined,
    iconSelected: Icons.euro,
    titolo: 'Finanziamenti',
  ),
  WebSidebarItem(
    route: RouteConstants.adminImport,
    label: 'Import Massivo',
    icon: Icons.upload_file_outlined,
    iconSelected: Icons.upload_file,
    titolo: 'Import Massivo',
    fullScreen: true,
  ),
  WebSidebarItem(
    route: RouteConstants.adminResetPassword,
    label: 'Reset Password',
    icon: Icons.lock_reset_outlined,
    iconSelected: Icons.lock_reset,
    titolo: 'Reset Password',
  ),
  WebSidebarItem(
    route: RouteConstants.adminCircolari,
    label: 'Circolari',
    icon: Icons.announcement_outlined,
    iconSelected: Icons.announcement,
    titolo: 'Circolari',
  ),
  WebSidebarItem(
    route: RouteConstants.chat,
    label: 'Chat',
    icon: Icons.chat_bubble_outline,
    iconSelected: Icons.chat_bubble,
    titolo: 'Chat',
  ),
];

// Navigazione TUTOR: 6 voci (Studenti rimossa, soglia spostata in Registro)
const _navTutor = <WebSidebarItem>[
  WebSidebarItem(
    route: RouteConstants.tutorDashboard,
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    iconSelected: Icons.dashboard,
    titolo: 'Dashboard Tutor',
  ),
  WebSidebarItem(
    route: RouteConstants.tutorCalendario,
    label: 'Calendario',
    icon: Icons.calendar_month_outlined,
    iconSelected: Icons.calendar_month,
    titolo: 'Calendario',
  ),
  WebSidebarItem(
    route: RouteConstants.tutorRegistro,
    label: 'Registro',
    icon: Icons.list_alt_outlined,
    iconSelected: Icons.list_alt,
    titolo: 'Registro Presenze',
  ),
  WebSidebarItem(
    route: RouteConstants.tutorCircolari,
    label: 'Circolari',
    icon: Icons.announcement_outlined,
    iconSelected: Icons.announcement,
    titolo: 'Circolari',
  ),
  WebSidebarItem(
    route: RouteConstants.tutorDocumenti,
    label: 'Documenti',
    icon: Icons.folder_outlined,
    iconSelected: Icons.folder,
    titolo: 'Documenti',
  ),
  WebSidebarItem(
    route: RouteConstants.chat,
    label: 'Chat',
    icon: Icons.chat_bubble_outline,
    iconSelected: Icons.chat_bubble,
    titolo: 'Chat',
  ),
];

// Navigazione TUTOR_AZ: 4 voci
const _navTutorAz = <WebSidebarItem>[
  WebSidebarItem(
    route: RouteConstants.tutorAzDashboard,
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    iconSelected: Icons.dashboard,
    titolo: 'Dashboard Tutor Aziendale',
  ),
  WebSidebarItem(
    route: RouteConstants.tutorAzStage,
    label: 'Stage',
    icon: Icons.business_center_outlined,
    iconSelected: Icons.business_center,
    titolo: 'Stage Attivi',
  ),
  WebSidebarItem(
    route: RouteConstants.tutorAzDiario,
    label: 'Diario',
    icon: Icons.menu_book_outlined,
    iconSelected: Icons.menu_book,
    titolo: 'Diario di Bordo',
  ),
  WebSidebarItem(
    route: RouteConstants.chat,
    label: 'Chat',
    icon: Icons.chat_bubble_outline,
    iconSelected: Icons.chat_bubble,
    titolo: 'Chat',
  ),
];

// Navigazione DOCENTE: 6 voci
const _navDocente = <WebSidebarItem>[
  WebSidebarItem(
    route: RouteConstants.docenteDashboard,
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    iconSelected: Icons.dashboard,
    titolo: 'Dashboard Docente',
  ),
  WebSidebarItem(
    route: RouteConstants.docenteValutazioni,
    label: 'Valutazioni',
    icon: Icons.assignment_outlined,
    iconSelected: Icons.assignment,
    titolo: 'Valutazioni Moduli',
  ),
  WebSidebarItem(
    route: RouteConstants.docenteLezioni,
    label: 'Lezioni',
    icon: Icons.menu_book_outlined,
    iconSelected: Icons.menu_book,
    titolo: 'Le Mie Lezioni',
  ),
  WebSidebarItem(
    route: RouteConstants.docenteCircolari,
    label: 'Circolari',
    icon: Icons.announcement_outlined,
    iconSelected: Icons.announcement,
    titolo: 'Circolari',
  ),
  WebSidebarItem(
    route: RouteConstants.docenteSchedaAula,
    label: 'Scheda Aula',
    icon: Icons.table_chart_outlined,
    iconSelected: Icons.table_chart,
    titolo: 'Scheda Valutazione Aula',
  ),
  WebSidebarItem(
    route: RouteConstants.chat,
    label: 'Chat',
    icon: Icons.chat_bubble_outline,
    iconSelected: Icons.chat_bubble,
    titolo: 'Chat',
  ),
];

// Navigazione STUDENTE: 7 voci
const _navStudente = <WebSidebarItem>[
  WebSidebarItem(
    route: RouteConstants.studenteDashboard,
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    iconSelected: Icons.dashboard,
    titolo: 'Dashboard',
  ),
  WebSidebarItem(
    route: RouteConstants.studenteLezioni,
    label: 'Lezioni',
    icon: Icons.menu_book_outlined,
    iconSelected: Icons.menu_book,
    titolo: 'Lezioni',
  ),
  WebSidebarItem(
    route: RouteConstants.studenteVoti,
    label: 'Voti',
    icon: Icons.grade_outlined,
    iconSelected: Icons.grade,
    titolo: 'I Miei Voti',
  ),
  WebSidebarItem(
    route: RouteConstants.studentePresenze,
    label: 'Presenze',
    icon: Icons.checklist_outlined,
    iconSelected: Icons.checklist,
    titolo: 'Le Mie Presenze',
  ),
  WebSidebarItem(
    route: RouteConstants.studenteCircolari,
    label: 'Circolari',
    icon: Icons.announcement_outlined,
    iconSelected: Icons.announcement,
    titolo: 'Circolari',
  ),
  WebSidebarItem(
    route: RouteConstants.studenteStage,
    label: 'Stage',
    icon: Icons.work_outline,
    iconSelected: Icons.work,
    titolo: 'Stage',
  ),
  WebSidebarItem(
    route: RouteConstants.chat,
    label: 'Chat',
    icon: Icons.chat_bubble_outline,
    iconSelected: Icons.chat_bubble,
    titolo: 'Chat',
  ),
];

/// Shell widget a 3 livelli per la navigazione web desktop/tablet/mobile.
///
/// Legge il ruolo da [authServiceProvider] a runtime. Non contiene redirect guard
/// (quella responsabilità è in [AppRouter.create]).
///
/// - ≥1024px: [WebSidebar] fisso a sinistra + content area
/// - ≥600px e <1024px: [NavigationRail] + content area
/// - <600px: [NavigationBar] in basso
class RoleAwareWebShell extends ConsumerWidget {
  /// Crea lo shell con il [navigationShell] di GoRouter.
  const RoleAwareWebShell({super.key, required this.navigationShell});

  /// Shell di navigazione GoRouter che gestisce le branch indicizzate.
  final StatefulNavigationShell navigationShell;

  /// Restituisce le voci di navigazione per il ruolo corrente.
  List<WebSidebarItem> _vociPerRuolo(String? ruolo) {
    switch (ruolo?.toUpperCase()) {
      case 'ADMIN':
        return _navAdmin;
      case 'TUTOR':
        return _navTutor;
      case 'TUTOR_AZ':
        return _navTutorAz;
      case 'DOCENTE':
        return _navDocente;
      case 'STUDENTE':
        return _navStudente;
      default:
        return [];
    }
  }

  /// Restituisce l'indice attivo confrontando il path corrente con le route delle voci.
  ///
  /// Usa la corrispondenza più specifica (route più lunga che fa prefix-match) per
  /// evitare che la dashboard (es. `/tutor`) matchi erroneamente tutte le sue
  /// sotto-route (es. `/tutor/calendario` inizia con `/tutor/`).
  /// Restituisce -1 se nessuna voce corrisponde.
  int _indiceCorrente(List<WebSidebarItem> voci, BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    int bestIndex = -1;
    int bestLength = -1;
    for (var i = 0; i < voci.length; i++) {
      final route = voci[i].route;
      if (location == route) {
        return i; // Corrispondenza esatta: ritorna subito
      }
      if (location.startsWith('$route/') && route.length > bestLength) {
        bestIndex = i;
        bestLength = route.length;
      }
    }
    return bestIndex;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authService = ref.watch(authServiceProvider);
    final ruolo = authService.state.ruolo;
    final voci = _vociPerRuolo(ruolo);

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1024) {
          return _buildDesktopLayout(context, ref, voci);
        } else if (constraints.maxWidth >= 600) {
          return _buildTabletLayout(context, ref, voci);
        } else {
          return _buildMobileLayout(context, ref, voci);
        }
      },
    );
  }

  /// Invalida [conversazioniProvider] prima di navigare a [route] se la
  /// destinazione è il tab Chat. Garantisce che la lista sia aggiornata
  /// indipendentemente dallo stato di mount di ChatShellScreen.
  void _onBeforeNavigate(WidgetRef ref, String route) {
    if (route == RouteConstants.chat) {
      ref.invalidate(conversazioniProvider);
    }
  }

  /// Costruisce il layout desktop (≥1024px): sidebar fissa + content area.
  Widget _buildDesktopLayout(
    BuildContext context,
    WidgetRef ref,
    List<WebSidebarItem> voci,
  ) {
    final indice = _indiceCorrente(voci, context);
    final currentTitolo = (indice >= 0 && indice < voci.length)
        ? (voci[indice].titolo ?? voci[indice].label)
        : 'ITS Register';

    return Scaffold(
      appBar: AppBar(
        title: Text(currentTitolo),
        automaticallyImplyLeading: false,
        actions: [
          NotificaBadge(onTap: () => context.push(RouteConstants.notifiche)),
          const SizedBox(width: 8),
          _buildUserMenu(context, ref),
          const SizedBox(width: 4),
        ],
      ),
      body: Row(
        children: [
          WebSidebar(
            voci: voci,
            indiceCorrente: indice,
            onBeforeNavigate: (route) => _onBeforeNavigate(ref, route),
          ),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }

  /// Costruisce il layout tablet (≥600px e <1024px): NavigationRail + content.
  Widget _buildTabletLayout(
    BuildContext context,
    WidgetRef ref,
    List<WebSidebarItem> voci,
  ) {
    final corrente = _indiceCorrente(voci, context);
    final chatCount = ref.watch(chatMsgsNonLettiProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          (corrente >= 0 && corrente < voci.length)
              ? (voci[corrente].titolo ?? voci[corrente].label)
              : 'ITS Register',
        ),
        automaticallyImplyLeading: false,
        actions: [
          NotificaBadge(onTap: () => context.push(RouteConstants.notifiche)),
          const SizedBox(width: 8),
          _buildUserMenu(context, ref),
          const SizedBox(width: 4),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: corrente < 0 ? 0 : corrente,
            onDestinationSelected: (i) {
              _onBeforeNavigate(ref, voci[i].route);
              context.go(voci[i].route);
            },
            labelType: NavigationRailLabelType.all,
            indicatorColor: Theme.of(context).colorScheme.primary.withAlpha(30),
            destinations: voci
                .map(
                  (v) => NavigationRailDestination(
                    icon: v.route == RouteConstants.chat && chatCount > 0
                        ? Badge(
                            label: Text(
                              chatCount > 99 ? '99+' : '$chatCount',
                            ),
                            child: Icon(v.icon),
                          )
                        : Icon(v.icon),
                    selectedIcon: v.route == RouteConstants.chat && chatCount > 0
                        ? Badge(
                            label: Text(
                              chatCount > 99 ? '99+' : '$chatCount',
                            ),
                            child: Icon(v.iconSelected ?? v.icon),
                          )
                        : Icon(v.iconSelected ?? v.icon),
                    label: Text(v.label),
                  ),
                )
                .toList(),
          ),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }

  /// Costruisce il layout mobile (<600px): content + bottom navigation.
  Widget _buildMobileLayout(
    BuildContext context,
    WidgetRef ref,
    List<WebSidebarItem> voci,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ITS Register'),
        actions: [
          NotificaBadge(onTap: () => context.push(RouteConstants.notifiche)),
          const SizedBox(width: 8),
          _buildUserMenu(context, ref),
          const SizedBox(width: 4),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: voci.isNotEmpty
          ? _buildBottomNav(context, ref, voci)
          : null,
    );
  }

  /// Costruisce la bottom navigation bar (max 5 voci).
  Widget _buildBottomNav(
    BuildContext context,
    WidgetRef ref,
    List<WebSidebarItem> voci,
  ) {
    final corrente = _indiceCorrente(voci, context);
    final chatCount = ref.watch(chatMsgsNonLettiProvider);
    // NavigationBar supporta max 5 destinazioni
    final slice = voci.take(5).toList();
    return NavigationBar(
      selectedIndex: corrente < 0 ? 0 : corrente.clamp(0, slice.length - 1),
      onDestinationSelected: (i) {
        _onBeforeNavigate(ref, slice[i].route);
        context.go(slice[i].route);
      },
      destinations: slice
          .map(
            (v) => NavigationDestination(
              icon: v.route == RouteConstants.chat && chatCount > 0
                  ? Badge(
                      label: Text(
                        chatCount > 99 ? '99+' : '$chatCount',
                      ),
                      child: Icon(v.icon),
                    )
                  : Icon(v.icon),
              selectedIcon: v.route == RouteConstants.chat && chatCount > 0
                  ? Badge(
                      label: Text(
                        chatCount > 99 ? '99+' : '$chatCount',
                      ),
                      child: Icon(v.iconSelected ?? v.icon),
                    )
                  : Icon(v.iconSelected ?? v.icon),
              label: v.label,
            ),
          )
          .toList(),
    );
  }

  /// Costruisce il menu utente (impostazioni + logout).
  Widget _buildUserMenu(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.account_circle_outlined),
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: 'profilo',
          child: ListTile(
            leading: Icon(Icons.settings),
            title: Text('Impostazioni'),
            dense: true,
          ),
        ),
        const PopupMenuItem(
          key: ValueKey('menu_logout'),
          value: 'logout',
          child: ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Esci', style: TextStyle(color: Colors.red)),
            dense: true,
          ),
        ),
      ],
      onSelected: (val) {
        switch (val) {
          case 'logout':
            ref.read(authServiceProvider).logout().then((_) {
              if (context.mounted) {
                context.go(RouteConstants.login);
              }
            });
          case 'profilo':
            context.push(RouteConstants.profilo);
        }
      },
    );
  }
}
