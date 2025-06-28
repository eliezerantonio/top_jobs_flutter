import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:top_jobs_flutter/core/cache/cache.dart';

class SecureStorageAdapter
    implements
        FetchSecureCacheStorage,
        DeleteSecureCacheStorage,
        SaveSecureCacheStorage {
  final FlutterSecureStorage secureStorage;

  SecureStorageAdapter(this.secureStorage);

  @override
  Future<void> delete(String key) async {
    secureStorage.delete(key: key);
  }

  @override
  Future<String?> fetch(String key) async {
    return await secureStorage.read(key: key);
  }

  @override
  Future<void> save({required String key, required String value}) async {
    await secureStorage.write(key: key, value: value);
  }
}
