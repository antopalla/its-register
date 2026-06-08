import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/auth/domain/auth_state.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/notifiche/domain/notifiche_provider.dart';

/// Voce di navigazione della sidebar desktop.
///
/// Raccoglie la route di destinazione, l'etichetta visuale, le icone
/// e un titolo opzionale per la AppBar della shell.
class WebSidebarItem {
  /// Crea una voce di navigazione per la sidebar.
  const WebSidebarItem({
    required this.route,
    required this.label,
    required this.icon,
    this.iconSelected,
    this.titolo,
    this.fullScreen = false,
  });

  /// Route GoRouter di destinazione.
  final String route;

  /// Etichetta visuale della voce.
  final String label;

  /// Icona non selezionata.
  final IconData icon;

  /// Icona selezionata (opzionale; usa [icon] se assente).
  final IconData? iconSelected;

  /// Titolo da mostrare nella AppBar quando questa voce è attiva.
  final String? titolo;

  /// Se true usa context.push() invece di context.go() per permettere
  /// il ritorno alla schermata precedente (per route full-screen fuori dallo shell).
  final bool fullScreen;
}

/// Sidebar desktop fissa (240px) con intestazione utente e lista navigazione.
///
/// Non usa [NavigationDrawer] né [NavigationRail]: widget custom per
/// rispettare il design a 3 livelli.
///
/// Riceve la lista di [voci] e l'[indiceCorrente] già calcolato dall'esterno
/// (tipicamente da `RoleAwareWebShell._indiceCorrente`).
class WebSidebar extends ConsumerWidget {
  /// Crea la sidebar desktop con le voci di navigazione.
  ///
  /// [voci] è la lista ordinata delle destinazioni. [indiceCorrente] indica
  /// quale voce è attualmente selezionata (0-based).
  /// [onBeforeNavigate]: callback opzionale chiamato PRIMA della navigazione;
  /// riceve la route di destinazione. Usato da [RoleAwareWebShell] per
  /// invalidare provider che devono essere freschi all'arrivo su certi tab
  /// (es. conversazioniProvider quando si naviga a /chat).
  const WebSidebar({
    super.key,
    required this.voci,
    required this.indiceCorrente,
    this.onBeforeNavigate,
  });

  /// Lista ordinata delle destinazioni di navigazione.
  final List<WebSidebarItem> voci;

  /// Indice (0-based) della voce correntemente selezionata.
  final int indiceCorrente;

  /// Callback chiamato prima della navigazione con la route di destinazione.
  final void Function(String route)? onBeforeNavigate;

  /// Larghezza fissa della sidebar in pixel logici.
  static const double width = 240.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authService = ref.watch(authServiceProvider);
    final state = authService.state;
    final chatCount = ref.watch(chatMsgsNonLettiProvider);

    return SizedBox(
      width: width,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context, state),
            const Divider(height: 1),
            Expanded(child: _buildNavList(context, chatCount)),
          ],
        ),
      ),
    );
  }

  /// Costruisce l'intestazione con nome utente e badge ruolo.
  Widget _buildHeader(BuildContext context, AuthState state) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ITS Register',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            state.username ?? '',
            style: theme.textTheme.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          if (state.ruolo != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                state.ruolo!,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Costruisce la lista delle voci di navigazione.
  Widget _buildNavList(BuildContext context, int chatBadgeCount) {
    return ListView.builder(
      itemCount: voci.length,
      itemBuilder: (context, i) => _SidebarItem(
          navItem: voci[i],
          isSelected: i == indiceCorrente,
          badgeCount: voci[i].route == RouteConstants.chat ? chatBadgeCount : 0,
          onTap: () {
            onBeforeNavigate?.call(voci[i].route);
            voci[i].fullScreen
                ? context.push(voci[i].route)
                : context.go(voci[i].route);
          },
        ),
    );
  }
}

/// Singola voce della sidebar con stile attivo/inattivo.
class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.navItem,
    required this.isSelected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final WebSidebarItem navItem;
  final bool isSelected;
  final VoidCallback onTap;

  /// Numero di notifiche non lette da mostrare come badge sull'icona.
  /// Se 0, il badge non viene mostrato.
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedBg = theme.colorScheme.primary.withAlpha(30);
    final indicatorColor = theme.colorScheme.primary;

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? selectedBg : Colors.transparent,
          border: Border(
            left: BorderSide(
              color: isSelected ? indicatorColor : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  isSelected
                      ? (navItem.iconSelected ?? navItem.icon)
                      : navItem.icon,
                  size: 20,
                  color: isSelected
                      ? indicatorColor
                      : theme.colorScheme.onSurfaceVariant,
                ),
                if (badgeCount > 0)
                  Positioned(
                    top: -4,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 14,
                        minHeight: 14,
                      ),
                      child: Text(
                        badgeCount > 99 ? '99+' : '$badgeCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                navItem.label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? indicatorColor
                      : theme.colorScheme.onSurface,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
