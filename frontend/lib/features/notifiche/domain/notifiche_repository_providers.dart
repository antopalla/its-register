import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/notifiche/data/http_notifica_repository.dart';
import 'package:frontend/features/notifiche/domain/i_notifica_repository.dart';

final notificaRepositoryProvider = Provider<INotificaRepository>((ref) {
  return HttpNotificaRepository(ref.watch(dioProvider));
});
