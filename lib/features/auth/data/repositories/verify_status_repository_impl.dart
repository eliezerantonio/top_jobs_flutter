import 'package:dartz/dartz.dart';

import 'package:top_jobs_flutter/core/failure.dart';

import 'package:top_jobs_flutter/features/auth/domain/entities/user_entity.dart';

import '../../domain/datasources/datasources.dart';
import '../../domain/repositories/repositories.dart';

class VerifyStatusRepositoryImpl implements VerifyStatusRepository {
  final VerifyStatusDatasource datasource;

  VerifyStatusRepositoryImpl(this.datasource);

  @override
  Future<Either<Failure, UserEntity>> verify() {
    return datasource.verify();
  }
}
