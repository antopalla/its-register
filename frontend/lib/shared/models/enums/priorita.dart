import 'package:json_annotation/json_annotation.dart';

/// Priorità di una circolare o notifica.
enum Priorita {
  @JsonValue('BASSA')
  bassa,
  @JsonValue('NORMALE')
  normale,
  @JsonValue('ALTA')
  alta,
  @JsonValue('URGENTE')
  urgente,
}
