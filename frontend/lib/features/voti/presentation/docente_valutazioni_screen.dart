import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/network/app_error.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/shared/widgets/docente_route_scope_error.dart';
import 'package:frontend/features/voti/domain/docente_valutazioni_viewmodel.dart';
import 'package:frontend/shared/models/response/gate_valutazione_response.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/core/router/route_constants.dart';

/// Schermata lista moduli Valutazioni per DOCENTE.
///
/// Mostra i moduli assegnati con badge gate (completato / in corso)
/// e un bottone Scheda abilitato solo quando il modulo è completato.
class DocenteValutazioniScreen extends ConsumerWidget {
  const DocenteValutazioniScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vmAsync = ref.watch(docenteValutazioniViewModelProvider);
    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => _buildContent(context, vm),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _buildError(context, ref, e),
      ),
    );
  }

  Widget _buildError(BuildContext context, WidgetRef ref, Object error) {
    if (error is AuthError) {
      return DocenteRouteScopeError.outOfScope(
        onRetry: () => ref.invalidate(docenteValutazioniViewModelProvider),
      );
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Errore: $error'),
          ShadButton(
            onPressed: () =>
                ref.invalidate(docenteValutazioniViewModelProvider),
            child: const Text('Riprova'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, DocenteValutazioniState vm) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Valutazioni Moduli',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          if (vm.moduli.isEmpty)
            const Center(child: Text('Nessun modulo assegnato'))
          else
            ...vm.moduli.map((m) => _ModuloValutazioneCard(modulo: m)),
        ],
      ),
    );
  }
}

/// Card per un singolo modulo nella lista valutazioni.
class _ModuloValutazioneCard extends StatelessWidget {
  const _ModuloValutazioneCard({required this.modulo});

  final ModuloValutazioneEntry modulo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ShadCard(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    modulo.moduloNome,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  _buildGateBadge(modulo.gate),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                modulo.edizioneNome,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 12),
              Row(children: [const Spacer(), _buildSchedaButton(context)]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGateBadge(GateValutazioneResponse? gate) {
    if (gate == null) {
      return const ShadBadge(child: Text('Caricamento...'));
    }
    if (gate.sbloccata) {
      return ShadBadge(
        backgroundColor: Colors.green.shade100,
        child: Text(
          'Completato ${gate.oreCompletate}/${gate.oreRichieste} ore',
          style: TextStyle(color: Colors.green.shade800),
        ),
      );
    }
    return ShadBadge(
      backgroundColor: Colors.amber.shade100,
      child: Text(
        'In corso ${gate.oreCompletate}/${gate.oreRichieste} ore',
        style: TextStyle(color: Colors.amber.shade900),
      ),
    );
  }

  Widget _buildSchedaButton(BuildContext context) {
    final gate = modulo.gate;
    if (gate == null || !gate.sbloccata) {
      return ShadTooltip(
        builder: (ctx) => Text(
          gate == null
              ? 'Caricamento stato modulo...'
              : 'Il modulo non è ancora completato (${gate.oreCompletate}/${gate.oreRichieste} ore)',
        ),
        child: const ShadButton(enabled: false, child: Text('Scheda')),
      );
    }
    return ShadButton(
      onPressed: () => context.push(
        RouteConstants.docenteSchedaStudente(
          modulo.moduloId,
          modulo.edizioneId,
        ),
      ),
      child: const Text('Scheda'),
    );
  }
}
