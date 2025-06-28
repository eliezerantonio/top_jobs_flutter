import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:top_jobs_flutter/features/shared/infrastructure/cache/secure_storage_adapter.dart';

SecureStorageAdapter makeSecureStorageAdapter() => SecureStorageAdapter(FlutterSecureStorage());
