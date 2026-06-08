import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/converters/local_time_converter.dart';

part 'presenza_stage_request.freezed.dart';
part 'presenza_stage_request.g.dart';

/// DTO richiesta per la firma delle presenze giornaliere di stage (TutorAziendale).
@freezed
class PresenzaStageRequest with _$PresenzaStageRequest {
  const factory PresenzaStageRequest({
    /// Data in formato YYYY-MM-DD.
    required String data,
    required bool presente,
    @NullableLocalTimeConverter() TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() TimeOfDay? orarioUscita,
    String? note,
  }) = _PresenzaStageRequest;

  factory PresenzaStageRequest.fromJson(Map<String, dynamic> json) =>
      _$PresenzaStageRequestFromJson(json);
}
