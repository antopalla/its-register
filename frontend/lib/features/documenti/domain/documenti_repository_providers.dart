import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/documenti/data/http_documento_repository.dart';
import 'package:frontend/features/documenti/domain/i_documento_repository.dart';

final documentoRepositoryProvider = Provider<IDocumentoRepository>((ref) {
  return HttpDocumentoRepository(ref.watch(dioProvider));
});
