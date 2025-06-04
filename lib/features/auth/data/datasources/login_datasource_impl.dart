import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/infrastructure/mappers/mappers.dart';

import '../../../../core/core.dart';
import '../../domain/datasources/datasources.dart';
import '../../domain/entities/entities.dart';
import '../../domain/helpers/helpers.dart';
import '../../infrastructure/user_response/user_response_api.dart';

class LoginDatasourceImpl implements LoginDatasource {
  final HttpClient _httpClient;

  LoginDatasourceImpl(this._httpClient);

  @override
  Future<Either<Failure, UserEntity>> login(AuthenticationParam params) {
    return _httpClient.post(
      url: "/auth/login",
      data: RemoteAuthenticationParams.fromDomain(params).toJson(),
      fromJson:
          (json) => UserMapper.userModelToEntity(
            UserResponseApi.fromJson(json).data.user,
          ),
    );
  }
}

class RemoteAuthenticationParams {
  final String email;
  final String password;

  RemoteAuthenticationParams({required this.email, required this.password});

  factory RemoteAuthenticationParams.fromDomain(AuthenticationParam params) =>
      RemoteAuthenticationParams(email: params.email, password: params.secret);

  Map<String, dynamic> toJson() => {"email": email, "password": password};
}
