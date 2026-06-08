import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/circolari/domain/circolari_provider.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata circolari per ROLE_STUDENTE.
///
/// Lista circolari indirizzate allo studente. Indicatore letto/non letto.
class CircolariStudenteScreen extends ConsumerWidget {
  const CircolariStudenteScreen({super.key});

  Color _colore(String priorita) {
    switch (priorita.toUpperCase()) {
      case 'URGENTE':
        return Colors.red;
      case 'ALTA':
        return Colors.orange;
      case 'NORMALE':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final circolariAsync = ref.watch(circolariProvider);

    return WebContentArea(
      child: circolariAsync.when(
        data: (circolari) {
          if (circolari.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Nessuna circolare'),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => ref.invalidate(circolariProvider),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Aggiorna'),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: circolari.length,
            itemBuilder: (ctx, i) => _CircolareStudenteTile(
              circolare: circolari[i],
              colore: _colore(circolari[i].priorita),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              AppSnackbar.messageFor(e),
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
      ),
    );
  }
}

class _CircolareStudenteTile extends StatelessWidget {
  const _CircolareStudenteTile({required this.circolare, required this.colore});

  final CircolareResponse circolare;
  final Color colore;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: colore.withAlpha(30),
        child: Icon(Icons.announcement, color: colore, size: 20),
      ),
      title: Text(circolare.titolo),
      subtitle: Text(
        '${circolare.autoreNome} ${circolare.autoreCognome} • '
        '${DateFormatter.fromIso(circolare.dataPubblicazione)}',
        style: Theme.of(context).textTheme.bodySmall,
      ),
      onTap: () {
        showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(circolare.titolo),
            content: Text(circolare.corpo),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Chiudi'),
              ),
            ],
          ),
        );
      },
    );
  }
}
