import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/features/auth/data/datasources/verify_status_datasource_impl.dart';
import 'package:top_jobs_flutter/features/auth/domain/repositories/repositories.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/http_client_provider.dart';

import '../../../data/repositories/repositories.dart';
import '../../factories/cache/secure_storage_adapter_factory.dart';

part 'verify_status_repository.g.dart';

@riverpod
VerifyStatusRepository verifyStatusRepository(Ref ref) {
  return VerifyStatusRepositoryImpl(
    VerifyStatusDatasourceImpl(
      httpClient: ref.read(htttpClientProvider),
      secureStorageAdapter: makeSecureStorageAdapter(),
    ),
  );
}
