import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/core/core.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';
import 'package:top_jobs_flutter/features/jobs/domain/repositories/get_advertisement_jobs_repository.dart';

import '../domain/datasources/get_advertisement_jobs_datasource.dart';

class GetAdvertisementJobsRepositoryImpl
    implements GetAdvertisementJobsRepository {
  final GetAdvertisementJobsDatasource datasource;

  GetAdvertisementJobsRepositoryImpl(this.datasource);
  @override
  Future<Either<Failure, List<AdvertisementJobEntity>>> findAlll() async {
    return datasource.findAlll();
  }
}
