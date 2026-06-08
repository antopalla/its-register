import 'package:freezed_annotation/freezed_annotation.dart';

part 'password_dimenticata_request.freezed.dart';
part 'password_dimenticata_request.g.dart';

/// DTO richiesta per la procedura di recupero password.
/// Il backend risponde sempre HTTP 200 (no username enumeration).
@freezed
class PasswordDimenticataRequest with _$PasswordDimenticataRequest {
  const factory PasswordDimenticataRequest({
    required String username,
  }) = _PasswordDimenticataRequest;

  factory PasswordDimenticataRequest.fromJson(Map<String, dynamic> json) =>
      _$PasswordDimenticataRequestFromJson(json);
}
