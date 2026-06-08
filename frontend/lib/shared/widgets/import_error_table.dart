import 'package:flutter/material.dart';
import 'package:frontend/shared/models/response/import_result_response.dart';

/// Tabella degli errori di importazione CSV/XLSX.
///
/// Mostrata in una dialog dopo una risposta HTTP 422 dall'endpoint
/// `POST /api/users/import`. Visualizza riga, campo e messaggio di errore.
class ImportErrorTable extends StatelessWidget {
  const ImportErrorTable({
    super.key,
    required this.risultato,
  });

  final ImportResultResponse risultato;

  @override
  Widget build(BuildContext context) {
    final errori = risultato.errori;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Importati: ${risultato.importati} / ${risultato.totaleRighe}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 8),
        if (errori.isEmpty)
          const Text('Nessun errore.')
        else ...[
          Text(
            '${errori.length} errori trovati:',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.red.shade700,
                ),
          ),
          const SizedBox(height: 8),
          Semantics(
            label: 'Tabella errori importazione',
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 16,
                headingRowHeight: 36,
                dataRowMinHeight: 32,
                dataRowMaxHeight: 48,
                columns: const [
                  DataColumn(label: Text('Riga')),
                  DataColumn(label: Text('Campo')),
                  DataColumn(label: Text('Messaggio')),
                ],
                rows: errori
                    .map(
                      (e) => DataRow(
                        cells: [
                          DataCell(Text('${e.riga}')),
                          DataCell(Text(e.campo)),
                          DataCell(
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 200),
                              child: Text(
                                e.messaggio,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
