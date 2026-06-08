import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

/// Converte LocalTime del backend (JSON: "HH:mm:ss") ↔ TimeOfDay Flutter.
///
/// Il backend Spring Boot serializza java.time.LocalTime come stringa ISO-8601:
///   "09:30:00"
///
/// Applicare con @LocalTimeConverter() sui campi dei DTO @freezed
/// che contengono orari (orarioInizio, orarioFine, orarioIngresso, orarioUscita).
class LocalTimeConverter implements JsonConverter<TimeOfDay, String> {
  const LocalTimeConverter();

  @override
  TimeOfDay fromJson(String json) {
    // Formato "HH:mm:ss" o "HH:mm"
    final parts = json.split(':');
    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }

  @override
  String toJson(TimeOfDay time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m:00';
  }
}

/// Variante nullable del converter per campi orario opzionali.
///
/// Usare @NullableLocalTimeConverter() per campi `TimeOfDay?`.
class NullableLocalTimeConverter implements JsonConverter<TimeOfDay?, String?> {
  const NullableLocalTimeConverter();

  @override
  TimeOfDay? fromJson(String? json) {
    if (json == null) return null;
    final parts = json.split(':');
    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }

  @override
  String? toJson(TimeOfDay? time) {
    if (time == null) return null;
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m:00';
  }
}
