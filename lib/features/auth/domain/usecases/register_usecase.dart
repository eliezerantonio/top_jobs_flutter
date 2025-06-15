import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/domain/helpers/helpers.dart';
import 'package:top_jobs_flutter/features/auth/domain/repositories/register_repository.dart';

import '../../../../core/core.dart';
import '../entities/user_entity.dart';

class RegisterUsecase {
  final RegisterRepository repository;

  RegisterUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call(RegisterParams params) {
    return repository.register(params);
  }
}
