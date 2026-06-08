import 'package:freezed_annotation/freezed_annotation.dart';

part 'circolare_response.freezed.dart';
part 'circolare_response.g.dart';

/// DTO risposta per una circolare pubblicata.
@freezed
class CircolareResponse with _$CircolareResponse {
  const factory CircolareResponse({
    required int id,
    required String titolo,
    required String corpo,
    required String dataPubblicazione,
    required String priorita,
    required int autoreId,
    required String autoreUsername,
    required String autoreNome,
    required String autoreCognome,
  }) = _CircolareResponse;

  factory CircolareResponse.fromJson(Map<String, dynamic> json) =>
      _$CircolareResponseFromJson(json);
}
