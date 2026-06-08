import 'package:flutter/material.dart';
import 'package:frontend/shared/models/enums/ruolo.dart';
import 'package:frontend/shared/models/enums/tipo_destinatario.dart';
import 'package:frontend/shared/models/request/circolare_destinatario_request.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/models/response/utente_ridotto_response.dart';

/// Selettore multi-tipo destinatari per una circolare.
///
/// Supporta le modalità:
/// - [TipoDestinatario.tutti]: toggle "Tutti"
/// - [TipoDestinatario.edizione]: dropdown edizione
/// - [TipoDestinatario.ruolo]: multiselect checkbox ruoli
/// - [TipoDestinatario.utente]: ricerca per username con aggiunta
///
/// Ogni destinatario aggiunto appare come chip rimuovibile.
class DestinatariPicker extends StatefulWidget {
  const DestinatariPicker({
    super.key,
    required this.edizioni,
    required this.utenti,
    required this.onCambiato,
    this.destinatariIniziali = const [],
  });

  final List<EdizioneResponse> edizioni;
  final List<UtenteRidottoResponse> utenti;
  final ValueChanged<List<CircolareDestinatarioRequest>> onCambiato;
  final List<CircolareDestinatarioRequest> destinatariIniziali;

  @override
  State<DestinatariPicker> createState() => _DestinatariPickerState();
}

class _DestinatariPickerState extends State<DestinatariPicker> {
  late List<CircolareDestinatarioRequest> _destinatari;
  final TextEditingController _ricercaController = TextEditingController();
  String _query = '';

  final List<Ruolo> _ruoliDisponibili = [
    Ruolo.studente,
    Ruolo.tutor,
    Ruolo.docente,
    Ruolo.tutorAz,
  ];

  @override
  void initState() {
    super.initState();
    _destinatari = List.from(widget.destinatariIniziali);
    _ricercaController.addListener(() {
      setState(() => _query = _ricercaController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    _ricercaController.dispose();
    super.dispose();
  }

  void _aggiungi(CircolareDestinatarioRequest d) {
    final giaPresente = _destinatari.any(
      (e) =>
          e.tipo == d.tipo &&
          e.edizioneId == d.edizioneId &&
          e.ruolo == d.ruolo &&
          e.utenteId == d.utenteId,
    );
    if (!giaPresente) {
      setState(() => _destinatari.add(d));
      widget.onCambiato(_destinatari);
    }
  }

  void _rimuovi(int index) {
    setState(() => _destinatari.removeAt(index));
    widget.onCambiato(_destinatari);
  }

  bool get _tuttiSelezionato => _destinatari
      .any((d) => d.tipo == TipoDestinatario.tutti);

  String _etichettaDestinatario(CircolareDestinatarioRequest d) {
    switch (d.tipo) {
      case TipoDestinatario.tutti:
        return 'Tutti';
      case TipoDestinatario.edizione:
        final ed = widget.edizioni.firstWhere(
          (e) => e.id == d.edizioneId,
          orElse: () => EdizioneResponse(
            id: 0,
            nome: 'Edizione ${d.edizioneId}',
            annoAccademico: '',
            stato: '',
          ),
        );
        return 'Edizione: ${ed.nome}';
      case TipoDestinatario.ruolo:
        return 'Ruolo: ${d.ruolo ?? ''}';
      case TipoDestinatario.utente:
        final u = widget.utenti.firstWhere(
          (u) => u.id == d.utenteId,
          orElse: () => UtenteRidottoResponse(
            id: 0,
            username: 'utente ${d.utenteId}',
            nome: '',
            cognome: '',
            ruolo: '',
          ),
        );
        return '${u.nome} ${u.cognome}';
    }
  }

  String _etichettaRuolo(Ruolo r) {
    switch (r) {
      case Ruolo.admin:
        return 'Admin';
      case Ruolo.tutor:
        return 'Tutor';
      case Ruolo.tutorAz:
        return 'Tutor Aziendale';
      case Ruolo.docente:
        return 'Docente';
      case Ruolo.studente:
        return 'Studente';
    }
  }

  String _jsonValueRuolo(Ruolo r) {
    switch (r) {
      case Ruolo.admin:
        return 'ADMIN';
      case Ruolo.tutor:
        return 'TUTOR';
      case Ruolo.tutorAz:
        return 'TUTOR_AZ';
      case Ruolo.docente:
        return 'DOCENTE';
      case Ruolo.studente:
        return 'STUDENTE';
    }
  }

  @override
  Widget build(BuildContext context) {
    final utentiFiltrati = _query.isEmpty
        ? widget.utenti
        : widget.utenti
            .where(
              (u) =>
                  u.username.toLowerCase().contains(_query) ||
                  u.nome.toLowerCase().contains(_query) ||
                  u.cognome.toLowerCase().contains(_query),
            )
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Chips destinatari selezionati
        if (_destinatari.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: List.generate(_destinatari.length, (i) {
              return Chip(
                label: Text(_etichettaDestinatario(_destinatari[i])),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => _rimuovi(i),
              );
            }),
          ),
          const Divider(),
        ],

        // Toggle TUTTI
        SwitchListTile(
          title: const Text('Tutti gli utenti'),
          value: _tuttiSelezionato,
          onChanged: (val) {
            if (val) {
              _aggiungi(
                const CircolareDestinatarioRequest(tipo: TipoDestinatario.tutti),
              );
            } else {
              setState(
                () => _destinatari
                    .removeWhere((d) => d.tipo == TipoDestinatario.tutti),
              );
              widget.onCambiato(_destinatari);
            }
          },
          dense: true,
        ),

        // Dropdown EDIZIONE
        if (widget.edizioni.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: DropdownButtonFormField<int>(
              decoration: const InputDecoration(
                labelText: 'Aggiungi edizione',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              items: widget.edizioni
                  .map(
                    (e) => DropdownMenuItem(
                      value: e.id,
                      child: Text(e.nome),
                    ),
                  )
                  .toList(),
              onChanged: (id) {
                if (id != null) {
                  _aggiungi(
                    CircolareDestinatarioRequest(
                      tipo: TipoDestinatario.edizione,
                      edizioneId: id,
                    ),
                  );
                }
              },
            ),
          ),
        ],

        // Multiselect RUOLO
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 8),
          child: Text(
            'Aggiungi per ruolo:',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        Wrap(
          spacing: 8,
          children: _ruoliDisponibili.map((r) {
            final jsonVal = _jsonValueRuolo(r);
            final selezionato = _destinatari.any(
              (d) =>
                  d.tipo == TipoDestinatario.ruolo && d.ruolo == jsonVal,
            );
            return FilterChip(
              label: Text(_etichettaRuolo(r)),
              selected: selezionato,
              onSelected: (val) {
                if (val) {
                  _aggiungi(
                    CircolareDestinatarioRequest(
                      tipo: TipoDestinatario.ruolo,
                      ruolo: jsonVal,
                    ),
                  );
                } else {
                  setState(
                    () => _destinatari.removeWhere(
                      (d) =>
                          d.tipo == TipoDestinatario.ruolo &&
                          d.ruolo == jsonVal,
                    ),
                  );
                  widget.onCambiato(_destinatari);
                }
              },
            );
          }).toList(),
        ),

        // Ricerca UTENTE
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _ricercaController,
            decoration: const InputDecoration(
              hintText: 'Cerca utente...',
              prefixIcon: Icon(Icons.search, size: 18),
              isDense: true,
              border: OutlineInputBorder(),
            ),
          ),
        ),
        if (_query.isNotEmpty)
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 160),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: utentiFiltrati.length,
              itemBuilder: (ctx, i) {
                final u = utentiFiltrati[i];
                return ListTile(
                  dense: true,
                  title: Text('${u.nome} ${u.cognome}'),
                  subtitle: Text(u.username),
                  trailing: const Icon(Icons.add, size: 16),
                  onTap: () {
                    _aggiungi(
                      CircolareDestinatarioRequest(
                        tipo: TipoDestinatario.utente,
                        utenteId: u.id,
                      ),
                    );
                    _ricercaController.clear();
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}
