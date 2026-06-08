import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata documenti di chiusura modulo per ROLE_DOCENTE.
///
/// Tre bottoni: Dichiarazione, Programma Didattico, Valutazione d'Aula.
/// POST /api/moduli/{id}/doc-chiusura?tipo=. Download automatico PDF.
class DocumentiChiusuraScreen extends ConsumerStatefulWidget {
  const DocumentiChiusuraScreen({
    super.key,
    required this.moduloId,
    required this.edizioneId,
  });

  final int moduloId;
  final int edizioneId;

  @override
  ConsumerState<DocumentiChiusuraScreen> createState() =>
      _DocumentiChiusuraScreenState();
}

class _DocumentiChiusuraScreenState
    extends ConsumerState<DocumentiChiusuraScreen> {
  String? _loadingTipo;

  Future<void> _genera(String tipo) async {
    setState(() => _loadingTipo = tipo);
    try {
      await ref
          .read(moduloRepositoryProvider)
          .generaDocumentoChiusura(widget.moduloId, tipo, widget.edizioneId);
      if (mounted) {
        AppSnackbar.showSuccess(context, 'Documento $tipo generato e scaricato');
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loadingTipo = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Documenti Chiusura Modulo')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Genera i documenti di chiusura per il modulo.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            _DocButton(
              titolo: 'Dichiarazione',
              sottotitolo: 'Dichiarazione di fine modulo',
              icona: Icons.description,
              tipo: 'DICHIARAZIONE',
              loading: _loadingTipo == 'DICHIARAZIONE',
              onTap: () => _genera('DICHIARAZIONE'),
            ),
            const SizedBox(height: 12),
            _DocButton(
              titolo: 'Programma Didattico',
              sottotitolo: 'Programma svolto del modulo',
              icona: Icons.menu_book,
              tipo: 'PROGRAMMA_DIDATTICO',
              loading: _loadingTipo == 'PROGRAMMA_DIDATTICO',
              onTap: () => _genera('PROGRAMMA_DIDATTICO'),
            ),
            const SizedBox(height: 12),
            _DocButton(
              titolo: 'Valutazione d\'Aula',
              sottotitolo: 'Registro valutazioni studenti',
              icona: Icons.grade,
              tipo: 'VALUTAZIONE_AULA',
              loading: _loadingTipo == 'VALUTAZIONE_AULA',
              onTap: () => _genera('VALUTAZIONE_AULA'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DocButton extends StatelessWidget {
  const _DocButton({
    required this.titolo,
    required this.sottotitolo,
    required this.icona,
    required this.tipo,
    required this.loading,
    required this.onTap,
  });

  final String titolo;
  final String sottotitolo;
  final IconData icona;
  final String tipo;
  final bool loading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icona, color: Theme.of(context).colorScheme.primary),
        title: Text(titolo, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(sottotitolo),
        trailing: loading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.download_outlined),
        onTap: loading ? null : onTap,
      ),
    );
  }
}
