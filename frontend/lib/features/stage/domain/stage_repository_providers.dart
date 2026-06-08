import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/stage/data/http_diario_bordo_repository.dart';
import 'package:frontend/features/stage/data/http_stage_repository.dart';
import 'package:frontend/features/stage/domain/i_diario_bordo_repository.dart';
import 'package:frontend/features/stage/domain/i_stage_repository.dart';

final stageRepositoryProvider = Provider<IStageRepository>((ref) {
  return HttpStageRepository(ref.watch(dioProvider));
});

final diarioBordoRepositoryProvider = Provider<IDiarioBordoRepository>((ref) {
  return HttpDiarioBordoRepository(ref.watch(dioProvider));
});
