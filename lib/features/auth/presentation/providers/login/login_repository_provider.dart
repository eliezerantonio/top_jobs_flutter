import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/features/auth/data/datasources/login_datasource_impl.dart';
import 'package:top_jobs_flutter/features/auth/data/repositories/login_repository_impl.dart';
import 'package:top_jobs_flutter/features/auth/presentation/factories/cache/secure_storage_adapter_factory.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/http_client_provider.dart';

import '../../../domain/repositories/repositories.dart';

part 'login_repository_provider.g.dart';

@riverpod
LoginRepository loginRepository(Ref ref) {
  return LoginRepositoryImpl(
    LoginDatasourceImpl(
      httpClient: ref.read(htttpClientProvider),
      secureStorageAdapter: makeSecureStorageAdapter(),
    ),
  );
}
