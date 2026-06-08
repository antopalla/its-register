import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/converters/local_time_converter.dart';

part 'diario_bordo_request.freezed.dart';
part 'diario_bordo_request.g.dart';

/// DTO richiesta per l'inserimento di una voce del diario di bordo (Studente Anno 2).
@freezed
class DiarioBordoRequest with _$DiarioBordoRequest {
  const factory DiarioBordoRequest({
    /// Data voce in formato YYYY-MM-DD.
    required String data,
    required String attivita,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
  }) = _DiarioBordoRequest;

  factory DiarioBordoRequest.fromJson(Map<String, dynamic> json) =>
      _$DiarioBordoRequestFromJson(json);
}
