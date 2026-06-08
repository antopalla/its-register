import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/priorita.dart';
import 'package:frontend/shared/models/request/circolare_destinatario_request.dart';

part 'circolare_request.freezed.dart';
part 'circolare_request.g.dart';

/// DTO richiesta per la pubblicazione di una circolare.
@freezed
class CircolareRequest with _$CircolareRequest {
  const factory CircolareRequest({
    required String titolo,
    required String corpo,
    required Priorita priorita,
    required List<CircolareDestinatarioRequest> destinatari,
  }) = _CircolareRequest;

  factory CircolareRequest.fromJson(Map<String, dynamic> json) =>
      _$CircolareRequestFromJson(json);
}
