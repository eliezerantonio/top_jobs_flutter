import 'package:dartz/dartz.dart';
import '../../../../core/core.dart';
import '../entities/entities.dart';

abstract class VerifyStatusDatasource {
  Future<Either<Failure, UserEntity>> verify();
}
