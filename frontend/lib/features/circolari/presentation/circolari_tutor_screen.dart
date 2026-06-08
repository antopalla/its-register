import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/circolari/domain/circolari_provider.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/shared/models/enums/priorita.dart';
import 'package:frontend/shared/models/request/circolare_destinatario_request.dart';
import 'package:frontend/shared/models/request/circolare_request.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/destinatari_picker.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata circolari per ROLE_TUTOR.
///
/// Lista circolari. Form nuova circolare con DestinatariPicker.
class CircolariTutorScreen extends ConsumerWidget {
  const CircolariTutorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final circolariAsync = ref.watch(circolariProvider);

    return WebContentArea(
      child: Stack(
        children: [
          circolariAsync.when(
            data: (circolari) {
              if (circolari.isEmpty) {
                return const Center(child: Text('Nessuna circolare'));
              }
              return ListView.builder(
                itemCount: circolari.length,
                itemBuilder: (ctx, i) =>
                    _CircolareListTile(circolare: circolari[i]),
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
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: () => _mostraFormCircolare(context, ref),
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _mostraFormCircolare(BuildContext context, WidgetRef ref) async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (context) => const ShadSheet(
        title: Text('Nuova circolare'),
        description: Text('Compila i campi e premi Pubblica'),
        child: _CircolareForm(),
      ),
    );
  }
}

class _CircolareListTile extends StatelessWidget {
  const _CircolareListTile({required this.circolare});
  final CircolareResponse circolare;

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
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _colore(circolare.priorita).withAlpha(30),
        child: Icon(Icons.announcement, color: _colore(circolare.priorita)),
      ),
      title: Text(circolare.titolo),
      subtitle: Text(
        '${circolare.autoreNome} ${circolare.autoreCognome} • '
        '${DateFormatter.fromIso(circolare.dataPubblicazione)}',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

class _CircolareForm extends ConsumerStatefulWidget {
  const _CircolareForm();

  @override
  ConsumerState<_CircolareForm> createState() => _CircolareFormState();
}

class _CircolareFormState extends ConsumerState<_CircolareForm> {
  final _formKey = GlobalKey<FormState>();
  final _titoloCtrl = TextEditingController();
  final _corpoCtrl = TextEditingController();
  Priorita _priorita = Priorita.normale;
  List<CircolareDestinatarioRequest> _destinatari = [];
  bool _loading = false;

  @override
  void dispose() {
    _titoloCtrl.dispose();
    _corpoCtrl.dispose();
    super.dispose();
  }

  Future<void> _pubblica() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_destinatari.isEmpty) {
      AppSnackbar.showWarning(context, 'Seleziona almeno un destinatario');
      return;
    }
    setState(() => _loading = true);
    try {
      await ref
          .read(circolariProvider.notifier)
          .pubblica(
            CircolareRequest(
              titolo: _titoloCtrl.text.trim(),
              corpo: _corpoCtrl.text.trim(),
              priorita: _priorita,
              destinatari: _destinatari,
            ),
          );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final edizioniAsync = ref.watch(edizioniProvider);

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Nuova circolare',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('circolare_titolo'),
                controller: _titoloCtrl,
                decoration: const InputDecoration(
                  labelText: 'Titolo *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Titolo obbligatorio'
                    : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                key: const ValueKey('circolare_contenuto'),
                controller: _corpoCtrl,
                decoration: const InputDecoration(
                  labelText: 'Testo *',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Testo obbligatorio' : null,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<Priorita>(
                key: ValueKey(_priorita),
                decoration: const InputDecoration(
                  labelText: 'Priorità',
                  border: OutlineInputBorder(),
                ),
                initialValue: _priorita,
                items: Priorita.values
                    .map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(p.name.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (v) =>
                    setState(() => _priorita = v ?? Priorita.normale),
              ),
              const SizedBox(height: 12),
              Text(
                'Destinatari',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              edizioniAsync.when(
                data: (edizioni) => DestinatariPicker(
                  edizioni: edizioni,
                  utenti: const [],
                  onCambiato: (d) => setState(() => _destinatari = d),
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => DestinatariPicker(
                  edizioni: const [],
                  utenti: const [],
                  onCambiato: (d) => setState(() => _destinatari = d),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                key: const ValueKey('circolare_salva_btn'),
                onPressed: _loading ? null : _pubblica,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Pubblica'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
