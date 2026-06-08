import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/converters/local_time_converter.dart';

part 'lezione_response.freezed.dart';
part 'lezione_response.g.dart';

/// DTO risposta per una lezione.
/// Gli orari arrivano dal backend come {hour, minute, second, nano}
/// e vengono convertiti in TimeOfDay tramite LocalTimeConverter.
@freezed
class LezioneResponse with _$LezioneResponse {
  const factory LezioneResponse({
    required int id,
    /// Data lezione in formato YYYY-MM-DD.
    required String data,
    @LocalTimeConverter() required TimeOfDay orarioInizio,
    @LocalTimeConverter() required TimeOfDay orarioFine,
    required String argomento,
    String? esercizi,
    required String stato,
    required int moduloId,
    required String moduloNome,
    required int moduloOreTotali,
    required int edizioneId,
    required String edizioneNome,
    /// Ore di assenza personali dello studente per questa lezione.
    /// Null per DOCENTE e altri ruoli: presente solo nella risposta di /api/lezioni/mie per STUDENTE.
    double? oreAssenzaPersonale,
  }) = _LezioneResponse;

  factory LezioneResponse.fromJson(Map<String, dynamic> json) =>
      _$LezioneResponseFromJson(json);
}
