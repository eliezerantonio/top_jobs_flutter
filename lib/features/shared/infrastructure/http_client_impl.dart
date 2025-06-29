import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:top_jobs_flutter/core/core.dart';

class HttpClientImpl implements HttpClient {
  final Dio _dio;

  HttpClientImpl(this._dio);
  @override
  Future<Either<Failure, T>> post<T>({
    required String url,
    required Map<String, dynamic> data,
    required Future<T> Function(dynamic json) fromJson,
  }) async {
    try {
      final response = await _dio.post(url, data: data);

      log("${response.data}");
      return  Right( await fromJson(response.data));
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      final serverMessage = e.response?.data["message"].toString();

      final errorMessage = _mapDioErrorToMessage(e, serverMessage);
      log("$errorMessage code: $statusCode");
      return Left(Failure(message: errorMessage, code: statusCode));
    } catch (e) {
      log("$e");
      return Left(Failure(message: "Unexpected error"));
    }
  }

  @override
  Future<Either<Failure, T>> get<T>({
    required String url,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParans,
    required T Function(dynamic json) fromJson,
  }) async {
    try {
      final response = await _dio.get(
        url,
        options: Options(headers: headers),
        queryParameters: queryParans,
      );

      log("${response.data}");
      return Right(fromJson(response.data));
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      final serverMessage = e.response?.data["message"].toString();

      final errorMessage = _mapDioErrorToMessage(e, serverMessage);
      log("$errorMessage code: $statusCode");
      return Left(Failure(message: errorMessage, code: statusCode));
    } catch (e) {
      log("$e");
      return Left(Failure(message: "Unexpected error"));
    }
  }
}

String _mapDioErrorToMessage(DioException e, String? serverMessage) {
  if (serverMessage?.isNotEmpty == true) return serverMessage!;

  final statusCode = e.response?.statusCode;

  switch (e.type) {
    case DioException.connectionTimeout:
    case DioException.sendTimeout:
    case DioException.receiveTimeout:
      return "Request timeout";
    case DioException.badResponse:
      return switch (statusCode) {
        401 => "Unauthorized, Please check your credentials",
        403 => "Access forbidden.",
        500 => "Internal server error.",
        _ => "Server error: $statusCode",
      };
    case DioExceptionType.unknown:
    default:
      return "Unknown or network error";
  }
}
