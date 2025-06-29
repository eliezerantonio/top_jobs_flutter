import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/domain/repositories/verify_status_repository.dart';

import '../../../../core/core.dart';
import '../entities/user_entity.dart';

class VerifyStatusUsecase {
  final VerifyStatusRepository repository;

  VerifyStatusUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call() {
    return repository.verify();
  }
}
