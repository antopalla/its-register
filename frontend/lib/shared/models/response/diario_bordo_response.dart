import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/converters/local_time_converter.dart';

part 'diario_bordo_response.freezed.dart';
part 'diario_bordo_response.g.dart';

/// DTO risposta per una voce del diario di bordo.
@freezed
class DiarioBordoResponse with _$DiarioBordoResponse {
  const factory DiarioBordoResponse({
    required int id,
    /// Data voce in formato YYYY-MM-DD.
    required String data,
    required String attivita,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
    required String stato,
    String? osservazioni,
    required int stageId,
  }) = _DiarioBordoResponse;

  factory DiarioBordoResponse.fromJson(Map<String, dynamic> json) =>
      _$DiarioBordoResponseFromJson(json);
}
