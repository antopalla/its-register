import 'package:freezed_annotation/freezed_annotation.dart';

part 'lezioni_stats_response.freezed.dart';
part 'lezioni_stats_response.g.dart';

/// Response con i conteggi delle lezioni per stato nelle edizioni attive.
///
/// Restituita da GET /api/lezioni/stats: solo per ROLE_ADMIN.
@freezed
class LezioniStatsResponse with _$LezioniStatsResponse {
  const factory LezioniStatsResponse({
    /// Numero di lezioni in stato PIANIFICATA nelle edizioni attive.
    required int pianificate,

    /// Numero di lezioni in stato IN_CORSO nelle edizioni attive.
    required int inCorso,

    /// Numero di lezioni in stato COMPLETATA nelle edizioni attive.
    required int completate,
  }) = _LezioniStatsResponse;

  factory LezioniStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$LezioniStatsResponseFromJson(json);
}
