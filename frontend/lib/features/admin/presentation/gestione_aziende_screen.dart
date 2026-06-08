import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/admin/domain/aziende_provider.dart';
import 'package:frontend/shared/models/request/azienda_request.dart';
import 'package:frontend/shared/models/response/azienda_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata CRUD aziende per ROLE_ADMIN con navigazione al dettaglio.
class GestioneAziendeScreen extends ConsumerWidget {
  const GestioneAziendeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aziendeAsync = ref.watch(aziendeProvider);

    return WebContentArea(
      child: Stack(
        children: [
          aziendeAsync.when(
            data: (aziende) {
              if (aziende.isEmpty) {
                return const Center(child: Text('Nessuna azienda registrata'));
              }
              return Builder(
                builder: (scaffoldContext) => ListView.builder(
                  itemCount: aziende.length,
                  itemBuilder: (ctx, i) => _AziendaTile(
                    azienda: aziende[i],
                    onModifica: () =>
                        _mostraForm(scaffoldContext, ref, aziende[i]),
                    onElimina: () =>
                        _elimina(scaffoldContext, ref, aziende[i]),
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
                  ShadButton.outline(
                    onPressed: () => ref.invalidate(aziendeProvider),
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
    AziendaResponse? azienda,
  ) async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (ctx) => ShadSheet(
        title: Text(azienda != null ? 'Modifica azienda' : 'Nuova azienda'),
        description: const Text('Compila i campi e premi Salva'),
        child: _AziendaForm(azienda: azienda),
      ),
    );
  }

  Future<void> _elimina(
    BuildContext context,
    WidgetRef ref,
    AziendaResponse azienda,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDialog(
        titolo: 'Elimina azienda',
        messaggio:
            'Eliminare "${azienda.ragioneSociale}"? L\'operazione è irreversibile.',
        coloreConferma: Colors.red,
      ),
    );
    if (ok == true) {
      try {
        await ref.read(aziendeProvider.notifier).elimina(azienda.id);
      } catch (e) {
        if (context.mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tile singola azienda
// ─────────────────────────────────────────────────────────────────────────────

class _AziendaTile extends StatelessWidget {
  const _AziendaTile({
    required this.azienda,
    required this.onModifica,
    required this.onElimina,
  });

  final AziendaResponse azienda;
  final VoidCallback onModifica;
  final VoidCallback onElimina;

  @override
  Widget build(BuildContext context) {
    final parts = <String>[
      if (azienda.piva != null && azienda.piva!.isNotEmpty) azienda.piva!,
      if (azienda.referente != null && azienda.referente!.isNotEmpty)
        azienda.referente!,
    ];

    return ListTile(
      onTap: () {
        final uri = Uri(
          path: RouteConstants.adminAziendaDetail(azienda.id),
          queryParameters: {'nome': azienda.ragioneSociale},
        );
        context.push(uri.toString());
      },
      leading: CircleAvatar(
        backgroundColor: Colors.indigo.withAlpha(30),
        child: const Icon(Icons.business, color: Colors.indigo),
      ),
      title: Text(azienda.ragioneSociale),
      subtitle: parts.isNotEmpty ? Text(parts.join(' • ')) : null,
      trailing: PopupMenuButton<String>(
        itemBuilder: (_) => const [
          PopupMenuItem(value: 'modifica', child: Text('Modifica')),
          PopupMenuItem(
            value: 'elimina',
            child: Text('Elimina', style: TextStyle(color: Colors.red)),
          ),
        ],
        onSelected: (v) {
          if (v == 'modifica') onModifica();
          if (v == 'elimina') onElimina();
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Form: Crea / Modifica Azienda
// ─────────────────────────────────────────────────────────────────────────────

class _AziendaForm extends ConsumerStatefulWidget {
  const _AziendaForm({this.azienda});

  final AziendaResponse? azienda;

  @override
  ConsumerState<_AziendaForm> createState() => _AziendaFormState();
}

class _AziendaFormState extends ConsumerState<_AziendaForm>
    with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _ragioneSocialeCtrl = TextEditingController();
  final _sedeLegaleCtrl = TextEditingController();
  final _referenteCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _pivaCtrl = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.azienda != null) {
      final a = widget.azienda!;
      _ragioneSocialeCtrl.text = a.ragioneSociale;
      _sedeLegaleCtrl.text = a.sedeLegale ?? '';
      _referenteCtrl.text = a.referente ?? '';
      _telefonoCtrl.text = a.telefono ?? '';
      _emailCtrl.text = a.email ?? '';
      _pivaCtrl.text = a.piva ?? '';
    }
  }

  @override
  void dispose() {
    _ragioneSocialeCtrl.dispose();
    _sedeLegaleCtrl.dispose();
    _referenteCtrl.dispose();
    _telefonoCtrl.dispose();
    _emailCtrl.dispose();
    _pivaCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    final request = AziendaRequest(
      ragioneSociale: _ragioneSocialeCtrl.text.trim(),
      sedeLegale: _sedeLegaleCtrl.text.trim().isEmpty
          ? null
          : _sedeLegaleCtrl.text.trim(),
      referente: _referenteCtrl.text.trim().isEmpty
          ? null
          : _referenteCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim().isEmpty
          ? null
          : _telefonoCtrl.text.trim(),
      email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
      piva: _pivaCtrl.text.trim().isEmpty ? null : _pivaCtrl.text.trim(),
    );
    try {
      if (widget.azienda != null) {
        await ref
            .read(aziendeProvider.notifier)
            .aggiorna(widget.azienda!.id, request);
      } else {
        await ref.read(aziendeProvider.notifier).crea(request);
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
            const SizedBox(height: 12),
            TextFormField(
              key: const ValueKey('azienda_ragione_sociale'),
              controller: _ragioneSocialeCtrl,
              decoration: const InputDecoration(
                labelText: 'Ragione sociale *',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  validateRequired(v, fieldName: 'Ragione sociale'),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: const ValueKey('azienda_sede_legale'),
              controller: _sedeLegaleCtrl,
              decoration: const InputDecoration(
                labelText: 'Sede legale',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    key: const ValueKey('azienda_referente'),
                    controller: _referenteCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Referente',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    key: const ValueKey('azienda_telefono'),
                    controller: _telefonoCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Telefono',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    key: const ValueKey('azienda_email'),
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                   child: TextFormField(
                    key: const ValueKey('azienda_piva'),
                    controller: _pivaCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'P.IVA *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'P.IVA obbligatoria';
                      final cleaned = v.trim();
                      if (!RegExp(r'^\d{11}$').hasMatch(cleaned)) {
                        return 'P.IVA non valida: deve avere esattamente 11 cifre numeriche';
                      }
                      return null;
                    },
                  ),
                ),
              ],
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
