import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/admin/domain/moduli_provider.dart';
import 'package:frontend/shared/models/request/modulo_request.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata CRUD moduli per ROLE_ADMIN.
class GestioneModuliScreen extends ConsumerWidget {
  const GestioneModuliScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moduliAsync = ref.watch(moduliProvider);

    return WebContentArea(
      child: Stack(
        children: [
          moduliAsync.when(
            data: (moduli) {
              if (moduli.isEmpty) {
                return const Center(child: Text('Nessun modulo registrato'));
              }
              return ListView.builder(
                itemCount: moduli.length,
                itemBuilder: (ctx, i) => ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.book)),
                  title: Text(moduli[i].nome),
                  subtitle: Text(
                    '${moduli[i].oreTotali}h'
                    '${moduli[i].riutilizzabile ? ' • Riutilizzabile' : ''}',
                  ),
                  trailing: PopupMenuButton<String>(
                    itemBuilder: (_) => [
                      const PopupMenuItem(value: 'modifica', child: Text('Modifica')),
                      const PopupMenuItem(
                        value: 'elimina',
                        child: Text(
                          'Elimina',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                    onSelected: (v) async {
                      if (v == 'modifica') {
                        await _mostraForm(context, ref, moduli[i]);
                      } else if (v == 'elimina') {
                        await _elimina(context, ref, moduli[i]);
                      }
                    },
                  ),
                ),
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
                    onPressed: () => ref.invalidate(moduliProvider),
                    child: const Text('Riprova'),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: () => _mostraForm(context, ref, null),
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _mostraForm(
    BuildContext context,
    WidgetRef ref,
    ModuloResponse? modulo,
  ) async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (context) => ShadSheet(
        title: Text(modulo != null ? 'Modifica modulo' : 'Nuovo modulo'),
        description: const Text('Compila i campi e premi Salva'),
        child: _ModuloForm(modulo: modulo),
      ),
    );
  }

  Future<void> _elimina(
    BuildContext context,
    WidgetRef ref,
    ModuloResponse modulo,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDialog(
        titolo: 'Elimina modulo',
        messaggio: 'Eliminare il modulo ${modulo.nome}?',
        coloreConferma: Colors.red,
      ),
    );
    if (ok == true) {
      try {
        await ref.read(moduliProvider.notifier).elimina(modulo.id);
      } catch (e) {
        if (context.mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }
}

class _ModuloForm extends ConsumerStatefulWidget {
  const _ModuloForm({this.modulo});
  final ModuloResponse? modulo;

  @override
  ConsumerState<_ModuloForm> createState() => _ModuloFormState();
}

class _ModuloFormState extends ConsumerState<_ModuloForm> with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _oreCtrl = TextEditingController();
  final _descrizioneCtrl = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.modulo != null) {
      final m = widget.modulo!;
      _nomeCtrl.text = m.nome;
      _oreCtrl.text = '${m.oreTotali}';
      _descrizioneCtrl.text = m.descrizione ?? '';
    }
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _oreCtrl.dispose();
    _descrizioneCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    final req = ModuloRequest(
      nome: _nomeCtrl.text.trim(),
      oreTotali: int.parse(_oreCtrl.text.trim()),
      descrizione: _descrizioneCtrl.text.trim().isEmpty
          ? null
          : _descrizioneCtrl.text.trim(),
    );
    try {
      if (widget.modulo != null) {
        await ref.read(moduliProvider.notifier).aggiorna(widget.modulo!.id, req);
      } else {
        await ref.read(moduliProvider.notifier).crea(req);
      }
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
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.modulo != null ? 'Modifica modulo' : 'Nuovo modulo',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const ValueKey('modulo_nome'),
              controller: _nomeCtrl,
              decoration: const InputDecoration(
                labelText: 'Nome modulo *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => validateRequired(v, fieldName: 'Nome'),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: const ValueKey('modulo_ore'),
              controller: _oreCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Ore totali *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => validateRequired(v, fieldName: 'Ore totali'),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: const ValueKey('modulo_descrizione'),
              controller: _descrizioneCtrl,
              decoration: const InputDecoration(
                labelText: 'Descrizione',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: const ValueKey('modulo_salva_btn'),
              onPressed: _loading ? null : _salva,
              child: _loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Salva'),
            ),
          ],
        ),
      ),
    );
  }
}
