import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Fallback leggibile per route legacy o percorsi DOCENTE fuori scope.
class DocenteRouteScopeError extends StatelessWidget {
  const DocenteRouteScopeError({
    super.key,
    required this.title,
    required this.message,
    this.primaryLabel = 'Vai a Valutazioni',
    this.primaryRoute = RouteConstants.docenteValutazioni,
    this.secondaryLabel = 'Vai a Lezioni',
    this.secondaryRoute = RouteConstants.docenteLezioni,
    this.onRetry,
  });

  final String title;
  final String message;
  final String primaryLabel;
  final String primaryRoute;
  final String secondaryLabel;
  final String secondaryRoute;
  final VoidCallback? onRetry;

  const DocenteRouteScopeError.legacyVoti({super.key})
    : title = 'Percorso non disponibile',
      message =
          'L\'inserimento voti non e piu disponibile da questo percorso. Usa la sezione Valutazioni per aprire le schede del modulo corretto.',
      primaryLabel = 'Apri Valutazioni',
      primaryRoute = RouteConstants.docenteValutazioni,
      secondaryLabel = 'Vai a Lezioni',
      secondaryRoute = RouteConstants.docenteLezioni,
      onRetry = null;

  const DocenteRouteScopeError.outOfScope({
    super.key,
    this.onRetry,
    this.title = 'Percorso non disponibile',
    this.message =
        'Questo modulo o questa edizione non sono disponibili nel tuo flusso docente. Torna a una sezione supportata e riapri il percorso corretto dalla sidebar.',
    this.primaryLabel = 'Apri Valutazioni',
    this.primaryRoute = RouteConstants.docenteValutazioni,
    this.secondaryLabel = 'Vai a Lezioni',
    this.secondaryRoute = RouteConstants.docenteLezioni,
  });

  @override
  Widget build(BuildContext context) {
    return WebContentArea(
      maxWidth: 720,
      child: Center(
        child: ShadCard(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(message),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ShadButton(
                      onPressed: () => context.go(primaryRoute),
                      child: Text(primaryLabel),
                    ),
                    ShadButton.outline(
                      onPressed: () => context.go(secondaryRoute),
                      child: Text(secondaryLabel),
                    ),
                    if (onRetry != null)
                      ShadButton.ghost(
                        onPressed: onRetry,
                        child: const Text('Riprova'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
