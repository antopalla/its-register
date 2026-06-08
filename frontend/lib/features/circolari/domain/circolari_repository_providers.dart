import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/circolari/data/http_circolare_repository.dart';
import 'package:frontend/features/circolari/domain/i_circolare_repository.dart';

final circolareRepositoryProvider = Provider<ICircolareRepository>((ref) {
  return HttpCircolareRepository(ref.watch(dioProvider));
});
