import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/converters/local_time_converter.dart';

part 'presenza_stage_response.freezed.dart';
part 'presenza_stage_response.g.dart';

/// DTO risposta per una presenza giornaliera di stage (allineato a FirmaPresenzaStageResponse.java).
@freezed
class PresenzaStageResponse with _$PresenzaStageResponse {
  const factory PresenzaStageResponse({
    required int id,
    /// Data in formato YYYY-MM-DD.
    required String data,
    required bool firmata,
    required bool presente,
    @NullableLocalTimeConverter() TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() TimeOfDay? orarioUscita,
    String? note,
    required int stageId,
  }) = _PresenzaStageResponse;

  factory PresenzaStageResponse.fromJson(Map<String, dynamic> json) =>
      _$PresenzaStageResponseFromJson(json);
}
