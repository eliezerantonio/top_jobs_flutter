import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/core/failure.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';
import 'package:top_jobs_flutter/features/jobs/domain/repositories/get_advertisement_jobs_repository.dart';

class GetAdvertisementJobsUsecase {
  final GetAdvertisementJobsRepository repository;

  GetAdvertisementJobsUsecase(this.repository);

  Future<Either<Failure, List<AdvertisementJobEntity>>> call() {
    return repository.findAlll();
  }
}
