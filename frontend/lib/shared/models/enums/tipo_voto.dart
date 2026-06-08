import 'package:json_annotation/json_annotation.dart';

/// Tipo di voto assegnato dal docente per un modulo.
enum TipoVoto {
  @JsonValue('IN_ITINERE')
  inItinere,
  @JsonValue('FINALE')
  finale;

  /// Parsa la stringa backend ('IN_ITINERE', 'FINALE').
  static TipoVoto fromString(String s) {
    switch (s.toUpperCase()) {
      case 'IN_ITINERE':
        return TipoVoto.inItinere;
      default:
        return TipoVoto.finale;
    }
  }
}
