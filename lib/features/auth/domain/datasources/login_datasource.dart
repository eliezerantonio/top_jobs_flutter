import 'package:dartz/dartz.dart';

import '../../../../core/failure.dart';
import '../entities/entities.dart';
import '../helpers/helpers.dart';

abstract class LoginDatasource {
  Future<Either<Failure, UserEntity>> login(AuthenticationParam params);
 
}
