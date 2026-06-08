import 'package:flutter/material.dart';
import 'package:frontend/shared/models/response/credenzial_download_response.dart';

/// BottomSheet mostrato dopo la creazione di un utente o il reset password.
///
/// Visualizza username generato, ruolo, link download .txt,
/// nota scadenza 24h e bottone chiudi.
class CredenzialiBottomSheet extends StatefulWidget {
  const CredenzialiBottomSheet({
    super.key,
    required this.username,
    required this.ruolo,
    required this.credenziali,
    required this.onDownload,
  });

  final String username;
  final String ruolo;
  final CredenzialDownloadResponse credenziali;

  /// Callback asincrono che esegue il download effettivo del file.
  /// La bottom sheet gestisce lo stato di caricamento e chiude il pannello al termine.
  final Future<void> Function() onDownload;

  static Future<void> mostra({
    required BuildContext context,
    required String username,
    required String ruolo,
    required CredenzialDownloadResponse credenziali,
    required Future<void> Function() onDownload,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CredenzialiBottomSheet(
        username: username,
        ruolo: ruolo,
        credenziali: credenziali,
        onDownload: onDownload,
      ),
    );
  }

  @override
  State<CredenzialiBottomSheet> createState() => _CredenzialiBottomSheetState();
}

class _CredenzialiBottomSheetState extends State<CredenzialiBottomSheet> {
  bool _isDownloading = false;
  String? _downloadError;

  Future<void> _handleDownload() async {
    setState(() {
      _isDownloading = true;
      _downloadError = null;
    });
    try {
      await widget.onDownload();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        setState(() {
          _isDownloading = false;
          _downloadError = 'Errore durante il download. Riprova.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              Text(
                'Utente creato con successo',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _InfoRow(etichetta: 'Username', valore: widget.username),
          const SizedBox(height: 8),
          _InfoRow(etichetta: 'Ruolo', valore: widget.ruolo),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Row(
              children: [
                const Icon(Icons.warning_amber, color: Colors.amber),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Le credenziali sono disponibili per '
                    '${widget.credenziali.scadenzaOre} ore. '
                    'Scarica e consegna subito il file.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          if (_downloadError != null) ...[
            const SizedBox(height: 8),
            Text(
              _downloadError!,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.red),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: Semantics(
              label: 'Scarica file credenziali .txt',
              child: ElevatedButton.icon(
                onPressed: _isDownloading ? null : _handleDownload,
                icon: _isDownloading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.download),
                label: Text(
                  _isDownloading ? 'Download in corso...' : 'Scarica credenziali (.txt)',
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: _isDownloading ? null : () => Navigator.of(context).pop(),
              child: const Text('Chiudi'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.etichetta,
    required this.valore,
  });

  final String etichetta;
  final String valore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$etichetta: ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
        ),
        Expanded(
          child: Text(
            valore,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
