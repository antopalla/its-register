import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/shared/models/response/lezioni_stats_response.dart';

/// Provider per i conteggi lezioni per stato nelle edizioni attive.
///
/// Chiama GET /api/lezioni/stats (solo ADMIN).
/// Usato da [AdminViewModel] per la dashboard admin.
final adminLezioniStatsProvider =
    FutureProvider.autoDispose<LezioniStatsResponse>((ref) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get<dynamic>(ApiConstants.lezioniStats);
  return LezioniStatsResponse.fromJson(
      response.data as Map<String, dynamic>);
});
