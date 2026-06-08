import 'package:freezed_annotation/freezed_annotation.dart';

part 'credenzial_download_response.freezed.dart';
part 'credenzial_download_response.g.dart';

/// DTO risposta dopo la creazione di un utente o il reset password.
/// Il downloadUrl scade dopo scadenzaOre ore (tipicamente 24h).
@freezed
class CredenzialDownloadResponse with _$CredenzialDownloadResponse {
  const factory CredenzialDownloadResponse({
    required String downloadUrl,
    required int scadenzaOre,
  }) = _CredenzialDownloadResponse;

  factory CredenzialDownloadResponse.fromJson(Map<String, dynamic> json) =>
      _$CredenzialDownloadResponseFromJson(json);
}
