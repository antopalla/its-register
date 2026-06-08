import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/voti/data/http_voto_repository.dart';
import 'package:frontend/features/voti/domain/i_voto_repository.dart';

final votoRepositoryProvider = Provider<IVotoRepository>((ref) {
  return HttpVotoRepository(ref.watch(dioProvider));
});
