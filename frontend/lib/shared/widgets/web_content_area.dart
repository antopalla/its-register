import 'package:flutter/material.dart';

/// Vincola il contenuto a larghezza massima e lo centra.
///
/// Usare su tutte le schermate di contenuto. Per form usare `maxWidth: 720`.
/// Aggiunge [padding] uniforme intorno al contenuto.
class WebContentArea extends StatelessWidget {
  /// Crea un wrapper con larghezza massima e centratura orizzontale.
  ///
  /// [child] è il widget da vincolare. [maxWidth] limita la larghezza massima
  /// (default 1280). [padding] aggiunge spazio intorno al contenuto (default
  /// EdgeInsets.all(24)).
  const WebContentArea({
    super.key,
    required this.child,
    this.maxWidth = 1280.0,
    this.padding = const EdgeInsets.all(24.0),
  });

  /// Widget figlio da vincolore alla larghezza massima.
  final Widget child;

  /// Larghezza massima del contenuto in pixel logici.
  ///
  /// Per form e dialoghi stretti usare 720.0.
  final double maxWidth;

  /// Padding interno intorno al [child].
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
