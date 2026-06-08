import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/finanziamenti_provider.dart';
import 'package:frontend/shared/models/enums/stato_edizione.dart';
import 'package:frontend/shared/models/request/edizione_request.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata CRUD edizioni per ROLE_ADMIN.
///
/// Gestisce edizioni con selezione finanziamento.
/// Azioni di assegnazione docente/modulo e iscrizione studente
/// sono disponibili nella pagina di dettaglio edizione.
class GestioneEdizioniScreen extends ConsumerWidget {
  const GestioneEdizioniScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final edizioniAsync = ref.watch(edizioniProvider);

    return WebContentArea(
      child: Stack(
        children: [
          edizioniAsync.when(
            data: (edizioni) {
              if (edizioni.isEmpty) {
                return const Center(child: Text('Nessuna edizione registrata'));
              }
              return Builder(
                builder: (scaffoldContext) => ListView.builder(
                  itemCount: edizioni.length,
                  itemBuilder: (ctx, i) => _EdizioneTile(
                    edizione: edizioni[i],
                    onModifica: () => _mostraForm(scaffoldContext, ref, edizioni[i]),
                    onElimina: () => _elimina(scaffoldContext, ref, edizioni[i]),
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
    EdizioneResponse? edizione,
  ) async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (context) => ShadSheet(
        title: Text(edizione != null ? 'Modifica edizione' : 'Nuova edizione'),
        description: const Text('Compila i campi e premi Salva'),
        child: _EdizioneForm(edizione: edizione),
      ),
    );
  }

  Future<void> _elimina(
    BuildContext context,
    WidgetRef ref,
    EdizioneResponse edizione,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDialog(
        titolo: 'Elimina edizione',
        messaggio: 'Eliminare l\'edizione ${edizione.nome}?',
        coloreConferma: Colors.red,
      ),
    );
    if (ok == true) {
      try {
        await ref.read(edizioniProvider.notifier).elimina(edizione.id);
      } catch (e) {
        if (context.mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }
}

class _EdizioneTile extends StatelessWidget {
  const _EdizioneTile({
    required this.edizione,
    required this.onModifica,
    required this.onElimina,
  });

  final EdizioneResponse edizione;
  final VoidCallback onModifica;
  final VoidCallback onElimina;

  Color _coloreStato(String stato) {
    switch (stato) {
      case 'ATTIVA':
        return Colors.green;
      case 'CONCLUSA':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        final uri = Uri(
          path: RouteConstants.adminEdizioneDetail(edizione.id),
          queryParameters: {'nome': edizione.nome},
        );
        context.push(uri.toString());
      },
      leading: CircleAvatar(
        backgroundColor: _coloreStato(edizione.stato).withAlpha(30),
        child: Icon(Icons.school, color: _coloreStato(edizione.stato)),
      ),
      title: Text(edizione.nome),
      subtitle: Text(
        '${edizione.annoAccademico} • ${edizione.stato}',
      ),
      trailing: PopupMenuButton<String>(
        itemBuilder: (_) => [
          const PopupMenuItem(value: 'modifica', child: Text('Modifica')),
          const PopupMenuItem(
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

class _EdizioneForm extends ConsumerStatefulWidget {
  const _EdizioneForm({this.edizione});
  final EdizioneResponse? edizione;

  @override
  ConsumerState<_EdizioneForm> createState() => _EdizioneFormState();
}

class _EdizioneFormState extends ConsumerState<_EdizioneForm>
    with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _annoAccademicoCtrl = TextEditingController();
  StatoEdizione _stato = StatoEdizione.attiva;
  int? _finanziamentoId;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.edizione != null) {
      final e = widget.edizione!;
      _nomeCtrl.text = e.nome;
      _annoAccademicoCtrl.text = e.annoAccademico;
      _stato = StatoEdizione.values.firstWhere(
        (s) => s.name.toUpperCase() == e.stato.toUpperCase(),
        orElse: () => StatoEdizione.attiva,
      );
      _finanziamentoId = e.finanziamentoId;
    }
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _annoAccademicoCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    final req = EdizioneRequest(
      nome: _nomeCtrl.text.trim(),
      annoAccademico: _annoAccademicoCtrl.text.trim(),
      stato: _stato,
      finanziamentoId: _finanziamentoId,
    );
    try {
      if (widget.edizione != null) {
        await ref
            .read(edizioniProvider.notifier)
            .aggiorna(widget.edizione!.id, req);
      } else {
        await ref.read(edizioniProvider.notifier).crea(req);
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
    final finanziamentiAsync = ref.watch(finanziamentiProvider);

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
              widget.edizione != null ? 'Modifica edizione' : 'Nuova edizione',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const ValueKey('edizione_nome'),
              controller: _nomeCtrl,
              decoration: const InputDecoration(
                labelText: 'Nome edizione *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => validateRequired(v, fieldName: 'Nome'),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: const ValueKey('edizione_anno_accademico'),
              controller: _annoAccademicoCtrl,
              decoration: const InputDecoration(
                labelText: 'Anno accademico (es. 2024/2025) *',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  validateRequired(v, fieldName: 'Anno accademico'),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<StatoEdizione>(
              key: ValueKey(_stato),
              decoration: const InputDecoration(
                labelText: 'Stato *',
                border: OutlineInputBorder(),
              ),
              initialValue: _stato,
              items: StatoEdizione.values
                  .map((s) => DropdownMenuItem(
                        value: s,
                        child: Text(s.name.toUpperCase()),
                      ))
                  .toList(),
              onChanged: (v) => setState(() => _stato = v ?? StatoEdizione.attiva),
            ),
            const SizedBox(height: 8),
            finanziamentiAsync.when(
              data: (list) => DropdownButtonFormField<int?>(
                key: ValueKey(_finanziamentoId),
                decoration: const InputDecoration(
                  labelText: 'Finanziamento (opzionale)',
                  border: OutlineInputBorder(),
                ),
                initialValue: _finanziamentoId,
                items: [
                  const DropdownMenuItem(value: null, child: Text('Nessuno')),
                  ...list.map(
                    (f) => DropdownMenuItem(
                      value: f.id,
                      child: Text(f.codiceBando),
                    ),
                  ),
                ],
                onChanged: (v) => setState(() => _finanziamentoId = v),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox.shrink(),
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
