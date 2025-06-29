import 'package:dartz/dartz.dart';
import 'package:top_jobs_flutter/core/failure.dart';

abstract class HttpClient {
  Future<Either<Failure, T>> post<T>({
    required String url,
    required Map<String, dynamic> data,
    required Future<T> Function(dynamic json) fromJson,
  });

  Future<Either<Failure, T>> get<T>({
    required String url,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParans,
    required T Function(dynamic json) fromJson,
  });
}
