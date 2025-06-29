import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/features/auth/infrastructure/mappers/mappers.dart';
import 'package:top_jobs_flutter/features/shared/infrastructure/cache/secure_storage_adapter.dart';

import '../../../../core/core.dart';
import '../../domain/datasources/datasources.dart';
import '../../domain/entities/entities.dart';
import '../../infrastructure/user_response/user_response_api.dart';

class VerifyStatusDatasourceImpl implements VerifyStatusDatasource {
  final HttpClient _httpClient;
  final SecureStorageAdapter _secureStorageAdapter;

  VerifyStatusDatasourceImpl({
    required HttpClient httpClient,
    required SecureStorageAdapter secureStorageAdapter,
  }) : _httpClient = httpClient,
       _secureStorageAdapter = secureStorageAdapter;

  @override
  Future<Either<Failure, UserEntity>> verify() async {
    final token = await _secureStorageAdapter.fetch("token");
    return _httpClient.get(
      url: "/auth/check-status",
      headers: {"Authorization": "Bearer $token"},
      fromJson: (json) {
        final result = UserResponseApi.fromJson(json).data;
        return UserMapper.userModelToEntity(result.user);
      },
    );
  }
}
