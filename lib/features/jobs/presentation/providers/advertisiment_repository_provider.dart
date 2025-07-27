import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/features/auth/presentation/factories/cache/secure_storage_adapter_factory.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/http_client_provider.dart';
import 'package:top_jobs_flutter/features/jobs/datasource/get_advertisement_jobs_datasource_impl.dart';
import 'package:top_jobs_flutter/features/jobs/datasource/get_advertisement_jobs_repository_impl.dart';
import 'package:top_jobs_flutter/features/jobs/domain/repositories/get_advertisement_jobs_repository.dart';

part 'advertisiment_repository_provider.g.dart';

@riverpod
GetAdvertisementJobsRepository getAdvertisementJobsRepository(Ref ref) {
  return GetAdvertisementJobsRepositoryImpl(
    GetAdvertisementJobsDatasourceImpl(
      httpClient: ref.read(htttpClientProvider),
      secureStorageAdapter: makeSecureStorageAdapter(),
    ),
  );
}
