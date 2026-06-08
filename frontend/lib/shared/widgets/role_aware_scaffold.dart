import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';

import 'package:frontend/shared/widgets/notifica_badge.dart';

/// Voce di navigazione per [RoleAwareScaffold].
class _NavItem {
  const _NavItem({
    required this.route,
    required this.label,
    required this.icon,
    this.iconSelected,
  });

  final String route;
  final String label;
  final IconData icon;
  final IconData? iconSelected;
}

/// Scaffold adattato al ruolo dell'utente.
///
/// Su schermi larghi (>= 600px) usa un [NavigationDrawer],
/// su schermi stretti usa [NavigationBar] (bottom navigation).
/// Mostra [NotificaBadge] sulla campanella nell'AppBar.
class RoleAwareScaffold extends ConsumerWidget {
  const RoleAwareScaffold({
    super.key,
    required this.titolo,
    required this.body,
    this.floatingActionButton,
  });

  final String titolo;
  final Widget body;
  final Widget? floatingActionButton;

  static const _navAdmin = [
    _NavItem(
      route: RouteConstants.adminDashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      iconSelected: Icons.dashboard,
    ),
    _NavItem(
      route: RouteConstants.adminUtenti,
      label: 'Utenti',
      icon: Icons.people_outlined,
      iconSelected: Icons.people,
    ),
    _NavItem(
      route: RouteConstants.adminEdizioni,
      label: 'Edizioni',
      icon: Icons.school_outlined,
      iconSelected: Icons.school,
    ),
    _NavItem(
      route: RouteConstants.adminCalendario,
      label: 'Calendario',
      icon: Icons.calendar_month_outlined,
      iconSelected: Icons.calendar_month,
    ),
    _NavItem(
      route: RouteConstants.adminAziende,
      label: 'Aziende',
      icon: Icons.business_outlined,
      iconSelected: Icons.business,
    ),
    _NavItem(
      route: RouteConstants.adminExport,
      label: 'Export',
      icon: Icons.download_outlined,
      iconSelected: Icons.download,
    ),
  ];

  static const _navTutor = [
    _NavItem(
      route: RouteConstants.tutorDashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      iconSelected: Icons.dashboard,
    ),
    _NavItem(
      route: RouteConstants.tutorCalendario,
      label: 'Calendario',
      icon: Icons.calendar_month_outlined,
      iconSelected: Icons.calendar_month,
    ),
    _NavItem(
      route: RouteConstants.tutorRegistro,
      label: 'Registro',
      icon: Icons.list_alt_outlined,
      iconSelected: Icons.list_alt,
    ),
    _NavItem(
      route: RouteConstants.tutorCircolari,
      label: 'Circolari',
      icon: Icons.announcement_outlined,
      iconSelected: Icons.announcement,
    ),
    _NavItem(
      route: RouteConstants.tutorDocumenti,
      label: 'Documenti',
      icon: Icons.folder_outlined,
      iconSelected: Icons.folder,
    ),
    _NavItem(
      route: RouteConstants.chat,
      label: 'Chat',
      icon: Icons.chat_bubble_outline,
      iconSelected: Icons.chat_bubble,
    ),
  ];

  static const _navTutorAz = [
    _NavItem(
      route: RouteConstants.tutorAzDashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      iconSelected: Icons.dashboard,
    ),
    _NavItem(
      route: RouteConstants.chat,
      label: 'Chat',
      icon: Icons.chat_bubble_outline,
      iconSelected: Icons.chat_bubble,
    ),
  ];

  static const _navDocente = [
    _NavItem(
      route: RouteConstants.docenteDashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      iconSelected: Icons.dashboard,
    ),
  ];

  static const _navStudente = [
    _NavItem(
      route: RouteConstants.studenteDashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      iconSelected: Icons.dashboard,
    ),
    _NavItem(
      route: RouteConstants.studenteLezioni,
      label: 'Lezioni',
      icon: Icons.menu_book_outlined,
      iconSelected: Icons.menu_book,
    ),
    _NavItem(
      route: RouteConstants.studenteVoti,
      label: 'Voti',
      icon: Icons.grade_outlined,
      iconSelected: Icons.grade,
    ),
    _NavItem(
      route: RouteConstants.studentePresenze,
      label: 'Presenze',
      icon: Icons.checklist_outlined,
      iconSelected: Icons.checklist,
    ),
    _NavItem(
      route: RouteConstants.studenteCircolari,
      label: 'Circolari',
      icon: Icons.announcement_outlined,
      iconSelected: Icons.announcement,
    ),
    _NavItem(
      route: RouteConstants.studenteStage,
      label: 'Stage',
      icon: Icons.work_outline,
      iconSelected: Icons.work,
    ),
    _NavItem(
      route: RouteConstants.chat,
      label: 'Chat',
      icon: Icons.chat_bubble_outline,
      iconSelected: Icons.chat_bubble,
    ),
  ];

  List<_NavItem> _vociPerRuolo(String? ruolo) {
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

  int _indiceCorrente(List<_NavItem> voci, BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    for (var i = 0; i < voci.length; i++) {
      if (location == voci[i].route ||
          location.startsWith('${voci[i].route}/')) {
        return i;
      }
    }
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authService = ref.watch(authServiceProvider);
    final ruolo = authService.state.ruolo;
    final voci = _vociPerRuolo(ruolo);
    final isLarge = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(titolo),
        actions: [
          NotificaBadge(
            onTap: () => context.push(RouteConstants.notifiche),
          ),
          const SizedBox(width: 8),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle_outlined),
            itemBuilder: (_) => [
              // Voci aggiuntive solo per ADMIN
              if (ruolo == 'ADMIN') ...[
                const PopupMenuItem(
                  value: 'moduli',
                  child: ListTile(
                    leading: Icon(Icons.library_books_outlined),
                    title: Text('Gestione Moduli'),
                    dense: true,
                  ),
                ),
                const PopupMenuItem(
                  value: 'finanziamenti',
                  child: ListTile(
                    leading: Icon(Icons.euro_outlined),
                    title: Text('Finanziamenti'),
                    dense: true,
                  ),
                ),
                const PopupMenuItem(
                  value: 'import',
                  child: ListTile(
                    leading: Icon(Icons.upload_file_outlined),
                    title: Text('Import Massivo'),
                    dense: true,
                  ),
                ),
                const PopupMenuItem(
                  value: 'statistiche',
                  child: ListTile(
                    leading: Icon(Icons.bar_chart_outlined),
                    title: Text('Statistiche'),
                    dense: true,
                  ),
                ),
                const PopupMenuItem(
                  value: 'reset_password',
                  child: ListTile(
                    leading: Icon(Icons.lock_reset_outlined),
                    title: Text('Reset Password'),
                    dense: true,
                  ),
                ),
                const PopupMenuDivider(),
              ],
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
                  title: Text(
                    'Esci',
                    style: TextStyle(color: Colors.red),
                  ),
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
                case 'moduli':
                  context.push(RouteConstants.adminModuli);
                case 'finanziamenti':
                  context.push(RouteConstants.adminFinanziamenti);
                case 'import':
                  context.push(RouteConstants.adminImport);
                case 'reset_password':
                  context.push(RouteConstants.adminResetPassword);
              }
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      drawer: isLarge ? null : _buildDrawer(context, voci),
      body: Row(
        children: [
          if (isLarge && voci.isNotEmpty)
            NavigationRail(
              selectedIndex: _indiceCorrente(voci, context),
              onDestinationSelected: (i) {
                context.go(voci[i].route);
              },
              labelType: NavigationRailLabelType.all,
              destinations: voci
                  .map(
                    (v) => NavigationRailDestination(
                      icon: Icon(v.icon),
                      selectedIcon: Icon(v.iconSelected ?? v.icon),
                      label: Text(v.label),
                    ),
                  )
                  .toList(),
            ),
          Expanded(child: body),
        ],
      ),
      bottomNavigationBar:
          (!isLarge && voci.isNotEmpty) ? _buildBottomNav(context, voci) : null,
      floatingActionButton: floatingActionButton,
    );
  }

  Widget _buildDrawer(BuildContext context, List<_NavItem> voci) {
    final corrente = _indiceCorrente(voci, context);
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text('ITS Register')),
          ...List.generate(voci.length, (i) {
            final v = voci[i];
            return ListTile(
              leading: Icon(
                i == corrente ? (v.iconSelected ?? v.icon) : v.icon,
              ),
              title: Text(v.label),
              selected: i == corrente,
              onTap: () {
                Navigator.of(context).pop();
                context.go(v.route);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, List<_NavItem> voci) {
    final corrente = _indiceCorrente(voci, context);
    // NavigationBar supporta max 5 destinazioni
    final slice = voci.take(5).toList();
    return NavigationBar(
      selectedIndex: corrente.clamp(0, slice.length - 1),
      onDestinationSelected: (i) => context.go(slice[i].route),
      destinations: slice
          .map(
            (v) => NavigationDestination(
              icon: Icon(v.icon),
              selectedIcon: Icon(v.iconSelected ?? v.icon),
              label: v.label,
            ),
          )
          .toList(),
    );
  }
}
