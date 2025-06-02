import 'package:dartz/dartz.dart';

import 'package:top_jobs_flutter/core/failure.dart';

import 'package:top_jobs_flutter/features/auth/domain/entities/user_entity.dart';

import 'package:top_jobs_flutter/features/auth/domain/helpers/authentication_param.dart';

import '../../domain/datasources/datasources.dart';
import '../../domain/repositories/repositories.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDatasource datasource;

  LoginRepositoryImpl(this.datasource);

  @override
  Future<Either<Failure, UserEntity>> login(AuthenticationParam params) {
    return datasource.login(params);
  }
}
