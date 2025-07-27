import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/core/failure.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';

abstract class GetAdvertisementJobsDatasource {
  Future<Either<Failure, List<AdvertisementJobEntity>>> findAlll();
}
