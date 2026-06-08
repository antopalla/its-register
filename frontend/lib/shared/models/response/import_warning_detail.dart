import 'package:freezed_annotation/freezed_annotation.dart';

part 'import_warning_detail.freezed.dart';
part 'import_warning_detail.g.dart';

/// DTO per una riga saltata durante un import massivo (ruolo non mappato).
///
/// Mostrato nella sezione avvertimenti di [ImportMassivoScreen]
/// dopo un import parziale con righe saltate.
@freezed
class ImportWarningDetail with _$ImportWarningDetail {
  const factory ImportWarningDetail({
    required int riga,
    required String ruoloRilevato,
    required String messaggio,
  }) = _ImportWarningDetail;

  factory ImportWarningDetail.fromJson(Map<String, dynamic> json) =>
      _$ImportWarningDetailFromJson(json);
}
