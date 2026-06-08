import 'package:freezed_annotation/freezed_annotation.dart';

part 'cambio_password_request.freezed.dart';
part 'cambio_password_request.g.dart';

/// DTO richiesta per il cambio password volontario dalla schermata profilo.
@freezed
class CambioPasswordRequest with _$CambioPasswordRequest {
  const factory CambioPasswordRequest({
    required String passwordAttuale,
    required String nuovaPassword,
    required String confermaPassword,
  }) = _CambioPasswordRequest;

  factory CambioPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$CambioPasswordRequestFromJson(json);
}
