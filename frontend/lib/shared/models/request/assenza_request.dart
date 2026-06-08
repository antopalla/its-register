import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/converters/local_time_converter.dart';
import 'package:frontend/shared/models/enums/tipo_assenza.dart';

part 'assenza_request.freezed.dart';
part 'assenza_request.g.dart';

/// DTO per la singola assenza di uno studente da includere nella firma lezione.
@freezed
class AssenzaRequest with _$AssenzaRequest {
  const factory AssenzaRequest({
    required int studenteId,
    required TipoAssenza tipo,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
    String? note,
  }) = _AssenzaRequest;

  factory AssenzaRequest.fromJson(Map<String, dynamic> json) =>
      _$AssenzaRequestFromJson(json);
}
