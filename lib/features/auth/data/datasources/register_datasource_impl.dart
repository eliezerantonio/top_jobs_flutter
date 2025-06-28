import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/domain/datasources/register_datasource.dart';
import 'package:top_jobs_flutter/features/auth/infrastructure/mappers/mappers.dart';
import 'package:top_jobs_flutter/features/shared/infrastructure/cache/secure_storage_adapter.dart';

import '../../../../core/core.dart';
import '../../domain/datasources/datasources.dart';
import '../../domain/entities/entities.dart';
import '../../domain/helpers/helpers.dart';
import '../../infrastructure/user_response/user_response_api.dart';

class RegisterDatasourceImpl implements RegisterDatasource {
  final HttpClient _httpClient;
  final SecureStorageAdapter _secureStorageAdapter;

  RegisterDatasourceImpl({
    required HttpClient httpClient,
    required SecureStorageAdapter secureStorageAdapter,
  }) : _httpClient = httpClient,
       _secureStorageAdapter = secureStorageAdapter;

  @override
  Future<Either<Failure, UserEntity>> register(RegisterParams params) {
    return _httpClient.post(
      url: "/auth/register",
      data: RemoteRegisterParams.fromDomain(params).toJson(),
      fromJson: (json) async {
        final result = UserResponseApi.fromJson(json).data;
        await _secureStorageAdapter.save(key: "token", value: result.token);
        return UserMapper.userModelToEntity(result.user);
      },
    );
  }
}

class RemoteRegisterParams {
  String name;
  String phone;
  String email;
  String password;

  factory RemoteRegisterParams.fromDomain(RegisterParams params) =>
      RemoteRegisterParams(
        name: params.name,
        phone: params.phone,
        email: params.email,
        password: params.password,
      );

  RemoteRegisterParams({
    required this.name,
    required this.phone,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "phone": phone,
    "name": name,
  };
}
