import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/notifiche/domain/notifiche_provider.dart';

/// Badge contatore notifiche non lette.
///
/// Widget Riverpod aggiornato in tempo reale da [notificheNotifierProvider]:
/// riflette immediatamente le letture locali (segnaLetta) senza attendere
/// un refresh o un push WebSocket. I nuovi arrivi via WS confluiscono
/// comunque nel notifier tramite [notificheProvider].
class NotificaBadge extends ConsumerWidget {
  const NotificaBadge({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificheAsync = ref.watch(notificheNotifierProvider);

    final nonLette = notificheAsync.maybeWhen(
      data: (lista) => lista.where((n) => !n.letto).length,
      orElse: () => 0,
    );

    return Semantics(
      label: nonLette > 0
          ? 'Notifiche: $nonLette non lette'
          : 'Notifiche: nessuna nuova',
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.notifications_outlined),
            if (nonLette > 0)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    nonLette > 99 ? '99+' : '$nonLette',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
