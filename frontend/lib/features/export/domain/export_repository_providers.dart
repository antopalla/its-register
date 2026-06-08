import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/export/data/http_export_repository.dart';
import 'package:frontend/features/export/domain/i_export_repository.dart';

final exportRepositoryProvider = Provider<IExportRepository>((ref) {
  return HttpExportRepository(ref.watch(dioProvider));
});
