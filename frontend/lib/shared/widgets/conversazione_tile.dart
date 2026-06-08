import 'package:flutter/material.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/shared/models/response/conversazione_response.dart';

/// Tile per la lista delle conversazioni chat.
///
/// Mostra avatar utente (DIRETTA) o icona gruppo (GRUPPO),
/// nome conversazione, anteprima ultimo messaggio troncata,
/// badge non letti e timestamp relativo.
class ConversazioneTile extends StatelessWidget {
  const ConversazioneTile({
    super.key,
    required this.conversazione,
    this.ultimoMessaggio,
    this.nonLetti = 0,
    this.onTap,
  });

  final ConversazioneResponse conversazione;
  final String? ultimoMessaggio;
  final int nonLetti;
  final VoidCallback? onTap;

  bool get _isGruppo => conversazione.tipo.toUpperCase() == 'GRUPPO';

  String get _nomeVisualizzato {
    if (_isGruppo) {
      return conversazione.nome ?? 'Gruppo';
    }
    // Conversazione diretta: mostra i partecipanti
    if (conversazione.partecipanti.isNotEmpty) {
      return conversazione.partecipanti
          .map((p) => '${p.nome} ${p.cognome} (${p.ruolo})')
          .join(', ');
    }
    return 'Chat';
  }

  String _timestampRelativo(String dataIso) {
    try {
      final dt = DateTime.parse(dataIso);
      final ora = DateTime.now();
      final diff = ora.difference(dt);
      if (diff.inMinutes < 1) return 'adesso';
      if (diff.inHours < 1) return '${diff.inMinutes}m';
      if (diff.inDays < 1) return '${diff.inHours}h';
      if (diff.inDays < 7) return '${diff.inDays}g';
      return DateFormatter.formatShort(dt);
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: '$_nomeVisualizzato, '
          '${nonLetti > 0 ? '$nonLetti messaggi non letti' : 'nessun nuovo messaggio'}',
      button: true,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: _isGruppo
              ? theme.colorScheme.primaryContainer
              : theme.colorScheme.secondaryContainer,
          child: Icon(
            _isGruppo ? Icons.group : Icons.person,
            color: _isGruppo
                ? theme.colorScheme.primary
                : theme.colorScheme.secondary,
          ),
        ),
        title: Text(
          _nomeVisualizzato,
          overflow: TextOverflow.ellipsis,
          style: nonLetti > 0
              ? const TextStyle(fontWeight: FontWeight.bold)
              : null,
        ),
        subtitle: ultimoMessaggio != null
            ? Text(
                ultimoMessaggio!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              )
            : null,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _timestampRelativo(
                conversazione.ultimoMessaggioTimestamp ?? conversazione.dataCreazione,
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
            if (nonLetti > 0) ...[
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  nonLetti > 99 ? '99+' : '$nonLetti',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
