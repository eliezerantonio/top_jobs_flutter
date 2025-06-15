import 'package:dartz/dartz.dart';

import 'package:top_jobs_flutter/core/failure.dart';

import 'package:top_jobs_flutter/features/auth/domain/entities/user_entity.dart';

import '../../domain/datasources/datasources.dart';
import '../../domain/helpers/helpers.dart';
import '../../domain/repositories/repositories.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  final RegisterDatasource datasource;

  RegisterRepositoryImpl(this.datasource);

  @override
  Future<Either<Failure, UserEntity>> register(RegisterParams params) {
    return datasource.register(params);
  }
}
