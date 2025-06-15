import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_jobs_flutter/configs/configs.dart';
import 'package:top_jobs_flutter/features/auth/data/datasources/login_datasource_impl.dart';
import 'package:top_jobs_flutter/features/auth/data/repositories/login_repository_impl.dart';
import 'package:top_jobs_flutter/features/auth/domain/helpers/authentication_param.dart';
import 'package:top_jobs_flutter/features/auth/domain/usecases/login_usecase.dart';
import 'package:top_jobs_flutter/features/shared/infrastruture/http_client_impl.dart';

import 'features/auth/presentation/ui/helpers/helpers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(child: const MyApp()));

  await Environment.initEnvironment();

  final dio = Dio(BaseOptions(baseUrl: Environment.apiUrl));
  final httpClient = HttpClientImpl(dio);
  final remoteDatasource = LoginDatasourceImpl(httpClient);
  final repository = LoginRepositoryImpl(remoteDatasource);
  final usecase = LoginUsecase(repository);

  final result = await usecase(
    AuthenticationParam(
      email: "eliezer.user@gmail.com",
      secret: "eliezerF1r23",
    ),
  );

  result.fold(
    (failure) => log("falha ao logar: ${failure.message}"),
    (user) => log("Logado com sucesso: ${user.name}"),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'te.',
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(true),
      routerConfig: appRouter,
      scaffoldMessengerKey: MessagesService.messengerKey,
    );
  }
}
