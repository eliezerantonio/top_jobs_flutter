import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/domain/helpers/authentication_param.dart';
import 'package:top_jobs_flutter/features/auth/domain/repositories/login_repository.dart';

import '../../../../core/core.dart';
import '../entities/user_entity.dart';

class LoginUsecase {
  final LoginRepository repository;

  LoginUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call(AuthenticationParam params) {
    return repository.login(params);
  }
}
