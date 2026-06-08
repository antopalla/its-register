import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/calendario/data/http_lezione_repository.dart';
import 'package:frontend/features/calendario/domain/i_lezione_repository.dart';

final lezioneRepositoryProvider = Provider<ILezioneRepository>((ref) {
  return HttpLezioneRepository(ref.watch(dioProvider));
});
