import 'dart:developer';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';
import 'package:top_jobs_flutter/features/jobs/domain/usecases/get_advertisement_jobs_usecase.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/providers/advertisiment_repository_provider.dart';

part 'advertisement_provider.g.dart';

@Riverpod(keepAlive: true)
class AdvertisementJob extends _$AdvertisementJob {
  @override
  FutureOr<List<AdvertisementJobEntity>> build() {
    return [];
  }

  Future<void> findAll() async {
    final usecase = GetAdvertisementJobsUsecase(
      ref.read(getAdvertisementJobsRepositoryProvider),
    );

    final result = await usecase();

    result.fold(
      (failure) {
        log(failure.message);
      },
      (entities) {
        state = AsyncData(entities);
        log(entities.toString());
      },
    );
  }
}
