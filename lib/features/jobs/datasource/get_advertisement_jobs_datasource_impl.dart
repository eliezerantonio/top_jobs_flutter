import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/core/core.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';
import 'package:top_jobs_flutter/features/jobs/infrastructure/mappers/advertisement_mapper.dart';
import 'package:top_jobs_flutter/features/jobs/infrastructure/responses/advertisement_response.dart';
import 'package:top_jobs_flutter/features/shared/infrastructure/cache/secure_storage_adapter.dart';

import '../domain/datasources/get_advertisement_jobs_datasource.dart';

class GetAdvertisementJobsDatasourceImpl
    implements GetAdvertisementJobsDatasource {
  final HttpClient httpClient;
  final SecureStorageAdapter secureStorageAdapter;

  GetAdvertisementJobsDatasourceImpl({
    required this.httpClient,
    required this.secureStorageAdapter,
  });

  @override
  Future<Either<Failure, List<AdvertisementJobEntity>>> findAlll() async {
    final token = await secureStorageAdapter.fetch("token");

    return httpClient.get(
      url: "/advertisement-jobs",
      headers: {"Authorization": "Bearer $token"},
      fromJson:
          (json) =>
              AdvertisementResponseApi.fromJson(json).data
                  .map((element) => AdvertisementMapper.toEntity(element))
                  .toList(),
    );
  }
}
