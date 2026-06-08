import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/storage/secure_storage_service.dart';

/// Provider singleton per SecureStorageService.
final storageProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});
