import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/core/core.dart';
import 'package:top_jobs_flutter/features/shared/infrastructure/http_client_impl.dart';

import '../../../../configs/constants/env/envs.dart';

part 'http_client_provider.g.dart';

@riverpod
HttpClient htttpClient(Ref ref) =>
    HttpClientImpl(Dio(BaseOptions(baseUrl: Environment.apiUrl)));
