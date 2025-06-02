import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/datasources/datasources.dart';
import '../../domain/entities/entities.dart';
import '../../domain/helpers/helpers.dart';

class LoginDatasourceImpl implements LoginDatasource {
  @override
  Future<Either<Failure, UserEntity>> login(AuthenticationParam params) {
    // TODO: implement login
    throw UnimplementedError();
  }
}
