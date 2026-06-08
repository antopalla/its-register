import 'package:flutter/material.dart';
import 'package:frontend/shared/models/response/documento_response.dart';

/// Tile per un documento allegato (materiale didattico, chiusura modulo, ecc.).
///
/// Mostra icona tipo file, nome, dimensione formattata,
/// bottone download con [LinearProgressIndicator] durante il trasferimento.
class DocumentoListTile extends StatelessWidget {
  const DocumentoListTile({
    super.key,
    required this.documento,
    this.downloadProgress,
    this.onDownload,
    this.onDelete,
  });

  final DocumentoResponse documento;

  /// Valore 0.0-1.0 durante il download. Null = non in corso.
  final double? downloadProgress;
  final VoidCallback? onDownload;
  final VoidCallback? onDelete;

  IconData _icona(String mimeType) {
    if (mimeType.contains('pdf')) return Icons.picture_as_pdf;
    if (mimeType.contains('image')) return Icons.image_outlined;
    if (mimeType.contains('word') || mimeType.contains('document')) {
      return Icons.description_outlined;
    }
    if (mimeType.contains('spreadsheet') || mimeType.contains('excel')) {
      return Icons.table_chart_outlined;
    }
    return Icons.insert_drive_file_outlined;
  }

  String _formatDimensione(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)}KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
  }

  @override
  Widget build(BuildContext context) {
    final inDownload = downloadProgress != null;

    return Semantics(
      label:
          'Documento: ${documento.nome}, '
          '${_formatDimensione(documento.dimensione)}',
      child: ListTile(
        leading: Icon(_icona(documento.mimeType), size: 28),
        title: Text(documento.nome, overflow: TextOverflow.ellipsis),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _formatDimensione(documento.dimensione),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (inDownload) ...[
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: downloadProgress,
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
            ],
          ],
        ),
        trailing: inDownload
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onDelete != null)
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Elimina',
                      onPressed: onDelete,
                    ),
                  IconButton(
                    icon: const Icon(Icons.download_outlined),
                    tooltip: 'Scarica',
                    onPressed: onDownload,
                  ),
                ],
              ),
      ),
    );
  }
}
