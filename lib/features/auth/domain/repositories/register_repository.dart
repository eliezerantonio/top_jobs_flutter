import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/domain/helpers/helpers.dart';

import '../../../../core/core.dart';
import '../entities/entities.dart';

abstract class RegisterRepository {
  Future<Either<Failure, UserEntity>> register(RegisterParams params);
}
