import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_client.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';

/// Provider singleton per Dio configurato con DioInterceptor JWT.
///
/// Questo è il Dio usato da tutti i repository HTTP (tranne il refresh auth).
final dioProvider = Provider<Dio>((ref) {
  final interceptor = ref.watch(dioInterceptorProvider);
  return DioClient.create(interceptor: interceptor);
});
