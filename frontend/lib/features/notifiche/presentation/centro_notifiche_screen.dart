import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/features/notifiche/domain/notifiche_provider.dart';
import 'package:frontend/shared/models/response/notifica_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Centro notifiche.
///
/// Lista notifiche ordinate per data (recenti in cima).
/// Icona tipo, titolo, data/ora, badge letto/non letto.
/// Tap: segna letta + naviga a risorsa.
/// Pulsante "Segna tutte come lette".
class CentroNotificheScreen extends ConsumerWidget {
  const CentroNotificheScreen({super.key});

  IconData _icona(String tipo) {
    switch (tipo.toUpperCase()) {
      case 'NUOVA_CIRCOLARE':
        return Icons.announcement;
      case 'VOTO_PUBBLICATO':
        return Icons.grade;
      case 'DIARIO_VALIDATO':
        return Icons.book;
      case 'ASSENZA_REGISTRATA':
      case 'SOGLIA_ASSENZE_SUPERATA':
        return Icons.warning_amber;
      case 'LEZIONE_IMMINENTE':
        return Icons.schedule;
      case 'RESET_PASSWORD_RICHIESTO':
        return Icons.lock_reset;
      case 'NUOVO_MESSAGGIO':
        return Icons.chat;
      default:
        return Icons.notifications;
    }
  }

  Color _colore(String priorita) {
    switch (priorita.toUpperCase()) {
      case 'URGENTE':
        return Colors.red;
      case 'ALTA':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  String _formatData(String dataIso) {
    try {
      final dt = DateTime.parse(dataIso).toLocal();
      final ora = DateTime.now();
      final diff = ora.difference(dt);
      if (diff.inMinutes < 1) return 'ora';
      if (diff.inHours < 1) return '${diff.inMinutes}m fa';
      if (diff.inDays < 1) return '${diff.inHours}h fa';
      return DateFormatter.format(dt);
    } catch (_) {
      return DateFormatter.fromIso(dataIso);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificheAsync = ref.watch(notificheNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifiche')),
      body: WebContentArea(
        child: notificheAsync.when(
        data: (notifiche) {
          if (notifiche.isEmpty) {
            return const Center(child: Text('Nessuna notifica'));
          }
          return Column(
            children: [
              // Bottone "Segna tutte come lette"
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () async {
                        for (final n in notifiche.where((n) => !n.letto)) {
                          await ref
                              .read(notificheNotifierProvider.notifier)
                              .segnaLetta(n.id);
                        }
                      },
                      icon: const Icon(Icons.done_all, size: 16),
                      label: const Text('Segna tutte come lette'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: notifiche.length,
                  itemBuilder: (ctx, i) {
                    final n = notifiche[i];
                    return _NotificaTile(
                      notifica: n,
                      icona: _icona(n.tipo),
                      colore: _colore(n.priorita),
                      dataFormatted: _formatData(n.dataCreazione),
                      onTap: () async {
                        if (!n.letto) {
                          await ref
                              .read(notificheNotifierProvider.notifier)
                              .segnaLetta(n.id);
                        }
                        if (n.linkRiferimento != null && ctx.mounted) {
                          context.push(n.linkRiferimento!);
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  AppSnackbar.messageFor(e),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.error),
                ),
              ),
              ElevatedButton(
                onPressed: () => ref.invalidate(notificheNotifierProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class _NotificaTile extends StatelessWidget {
  const _NotificaTile({
    required this.notifica,
    required this.icona,
    required this.colore,
    required this.dataFormatted,
    required this.onTap,
  });

  final NotificaResponse notifica;
  final IconData icona;
  final Color colore;
  final String dataFormatted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: colore.withAlpha(notifica.letto ? 15 : 30),
        child: Icon(
          icona,
          color: notifica.letto ? Colors.grey : colore,
          size: 20,
        ),
      ),
      title: Text(
        notifica.titolo,
        style: TextStyle(
          fontWeight:
              notifica.letto ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Text(
        notifica.corpo,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            dataFormatted,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
          ),
          if (!notifica.letto)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                color: colore,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
      onTap: onTap,
    );
  }
}
