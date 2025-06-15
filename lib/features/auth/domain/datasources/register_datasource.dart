import 'package:dartz/dartz.dart';

import '../../../../core/failure.dart';
import '../entities/entities.dart';
import '../helpers/helpers.dart';

abstract class RegisterDatasource {
  Future<Either<Failure, UserEntity>> register(RegisterParams params);
}
