import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/infrastructure/mappers/mappers.dart';
import 'package:top_jobs_flutter/features/shared/infrastructure/cache/secure_storage_adapter.dart';

import '../../../../core/core.dart';
import '../../domain/datasources/datasources.dart';
import '../../domain/entities/entities.dart';
import '../../domain/helpers/helpers.dart';
import '../../infrastructure/user_response/user_response_api.dart';

class LoginDatasourceImpl implements LoginDatasource {
  final HttpClient _httpClient;
  final SecureStorageAdapter _secureStorageAdapter;

  LoginDatasourceImpl({
    required HttpClient httpClient,
    required SecureStorageAdapter secureStorageAdapter,
  }) : _httpClient = httpClient,
       _secureStorageAdapter = secureStorageAdapter;

  @override
  Future<Either<Failure, UserEntity>> login(AuthenticationParam params) {
    return _httpClient.post(
      url: "/auth/login",
      data: RemoteAuthenticationParams.fromDomain(params).toJson(),
      fromJson: (json) async {
        final result = UserResponseApi.fromJson(json).data;
        await _secureStorageAdapter.save(key: "token", value: result.token);
        return UserMapper.userModelToEntity(result.user);
      },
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
