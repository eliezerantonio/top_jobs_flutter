import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/features/auth/data/datasources/register_datasource_impl.dart';
import 'package:top_jobs_flutter/features/auth/data/repositories/register_repository_impl.dart';
import 'package:top_jobs_flutter/features/auth/presentation/factories/cache/secure_storage_adapter_factory.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/http_client_provider.dart';

import '../../../domain/repositories/repositories.dart';

part 'register_repository_provider.g.dart';

@riverpod
RegisterRepository registerRepository(Ref ref) {
  return RegisterRepositoryImpl(
    RegisterDatasourceImpl(
      httpClient: ref.read(htttpClientProvider),
      secureStorageAdapter: makeSecureStorageAdapter(),
    ),
  );
}
