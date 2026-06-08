import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/admin/domain/finanziamenti_provider.dart';
import 'package:frontend/shared/models/enums/ente_finanziamento.dart';
import 'package:frontend/shared/models/request/finanziamento_request.dart';
import 'package:frontend/shared/models/response/finanziamento_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata CRUD finanziamenti per ROLE_ADMIN.
class GestioneFinanziamentiScreen extends ConsumerWidget {
  const GestioneFinanziamentiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final finanziamentiAsync = ref.watch(finanziamentiProvider);

    return WebContentArea(
      child: Stack(
        children: [
          finanziamentiAsync.when(
            data: (list) {
              if (list.isEmpty) {
                return const Center(
                  child: Text('Nessun finanziamento registrato'),
                );
              }
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (ctx, i) => ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.euro),
                  ),
                  title: Text(list[i].codiceBando),
                  subtitle: Text(
                    '${list[i].ente} • Anno ${list[i].anno}'
                    '${list[i].importo != null ? ' • €${list[i].importo!.toStringAsFixed(0)}' : ''}',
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
                        await _mostraForm(context, ref, list[i]);
                      } else if (v == 'elimina') {
                        await _elimina(context, ref, list[i]);
                      }
                    },
                  ),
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
    FinanziamentoResponse? f,
  ) async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (context) => ShadSheet(
        title: Text(
          f != null ? 'Modifica finanziamento' : 'Nuovo finanziamento',
        ),
        description: const Text('Compila i campi e premi Salva'),
        child: _FinanziamentoForm(finanziamento: f),
      ),
    );
  }

  Future<void> _elimina(
    BuildContext context,
    WidgetRef ref,
    FinanziamentoResponse f,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDialog(
        titolo: 'Elimina finanziamento',
        messaggio: 'Eliminare il bando ${f.codiceBando}?',
        coloreConferma: Colors.red,
      ),
    );
    if (ok == true) {
      try {
        await ref.read(finanziamentiProvider.notifier).elimina(f.id);
      } catch (e) {
        if (context.mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }
}

class _FinanziamentoForm extends ConsumerStatefulWidget {
  const _FinanziamentoForm({this.finanziamento});
  final FinanziamentoResponse? finanziamento;

  @override
  ConsumerState<_FinanziamentoForm> createState() =>
      _FinanziamentoFormState();
}

class _FinanziamentoFormState extends ConsumerState<_FinanziamentoForm>
    with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _codiceBandoCtrl = TextEditingController();
  final _importoCtrl = TextEditingController();
  final _descrizioneCtrl = TextEditingController();
  int _anno = DateTime.now().year;
  EnteFinanziamento _ente = EnteFinanziamento.pnrr;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.finanziamento != null) {
      final f = widget.finanziamento!;
      _codiceBandoCtrl.text = f.codiceBando;
      _anno = f.anno;
      _importoCtrl.text = f.importo?.toString() ?? '';
      _descrizioneCtrl.text = f.descrizione ?? '';
      _ente = EnteFinanziamento.values.firstWhere(
        (e) => e.name.toUpperCase() == f.ente.toUpperCase(),
        orElse: () => EnteFinanziamento.pnrr,
      );
    }
  }

  @override
  void dispose() {
    _codiceBandoCtrl.dispose();
    _importoCtrl.dispose();
    _descrizioneCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    final req = FinanziamentoRequest(
      codiceBando: _codiceBandoCtrl.text.trim(),
      anno: _anno,
      importo: _importoCtrl.text.trim().isEmpty
          ? null
          : double.tryParse(_importoCtrl.text.trim()),
      ente: _ente,
      descrizione: _descrizioneCtrl.text.trim().isEmpty
          ? null
          : _descrizioneCtrl.text.trim(),
    );
    try {
      if (widget.finanziamento != null) {
        await ref
            .read(finanziamentiProvider.notifier)
            .aggiorna(widget.finanziamento!.id, req);
      } else {
        await ref.read(finanziamentiProvider.notifier).crea(req);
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
              widget.finanziamento != null
                  ? 'Modifica finanziamento'
                  : 'Nuovo finanziamento',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const ValueKey('finanziamento_codice_bando'),
              controller: _codiceBandoCtrl,
              decoration: const InputDecoration(
                labelText: 'Codice bando *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => validateRequired(v, fieldName: 'Codice bando'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: ValueKey(_anno),
                    decoration: const InputDecoration(
                      labelText: 'Anno *',
                      border: OutlineInputBorder(),
                    ),
                    initialValue: _anno,
                    items: List.generate(10, (i) {
                      final y = DateTime.now().year - 4 + i;
                      return DropdownMenuItem(
                        value: y,
                        child: Text(y.toString()),
                      );
                    }),
                    onChanged: (v) => setState(() => _anno = v ?? _anno),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    key: const ValueKey('finanziamento_importo'),
                    controller: _importoCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Importo (€)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v != null && v.trim().isNotEmpty && double.tryParse(v.trim()) == null) {
                        return 'Inserire un importo numerico valido';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<EnteFinanziamento>(
              key: ValueKey(_ente),
              decoration: const InputDecoration(
                labelText: 'Ente *',
                border: OutlineInputBorder(),
              ),
              initialValue: _ente,
              items: EnteFinanziamento.values
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e.name.toUpperCase()),
                      ))
                  .toList(),
              onChanged: (v) => setState(() => _ente = v ?? EnteFinanziamento.pnrr),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: const ValueKey('finanziamento_descrizione'),
              controller: _descrizioneCtrl,
              decoration: const InputDecoration(
                labelText: 'Descrizione',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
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
