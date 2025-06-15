import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/configs/configs.dart';

import 'package:top_jobs_flutter/core/failure.dart';
import 'package:top_jobs_flutter/features/auth/domain/entities/entities.dart';
import 'package:top_jobs_flutter/features/auth/domain/usecases/login_usecase.dart';
import 'package:top_jobs_flutter/features/auth/domain/usecases/usecases.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/login/login_repository_provider.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/register/register_repository_provider.dart';
import 'package:top_jobs_flutter/features/auth/presentation/ui/helpers/helpers.dart';

import '../../domain/helpers/helpers.dart';

part 'authentication_provider.g.dart';

enum AuthStatus { checking, authenticated, notAuthenticated }

class AuthenticationState {
  bool isLoading;
  UserEntity? userEntity;
  Failure? failure;
  AuthStatus authStatus;

  AuthenticationState({
    this.isLoading = false,
    this.userEntity,
    this.failure,
    this.authStatus = AuthStatus.checking,
  });

  AuthenticationState copyWith({
    bool? isLoading,
    UserEntity? userEntity,
    Failure? failure,
    AuthStatus? authStatus,
  }) {
    return AuthenticationState(
      isLoading: isLoading ?? this.isLoading,
      userEntity: userEntity ?? this.userEntity,
      failure: failure ?? this.failure,
      authStatus: authStatus ?? this.authStatus,
    );
  }
}

@Riverpod(keepAlive: true)
class Authentication extends _$Authentication {
  @override
  FutureOr<AuthenticationState> build() => AuthenticationState();

  Future<void> login(AuthenticationParam params) async {
    state = AsyncData(state.value!.copyWith(isLoading: true));
    final loginUsecase = LoginUsecase(ref.read(loginRepositoryProvider));

    final result = await loginUsecase(params);

    result.fold(
      (failure) =>
          MessagesService.showCustomSnackBar(failure.message, error: true),
      (user) => ref.read(appRouterProvider).go(homeScreen),
    );

    state = AsyncData(state.value!.copyWith(isLoading: false));
  }

  Future<void> register(RegisterParams params) async {
    state = AsyncData(state.value!.copyWith(isLoading: true));

    final registerUsecase = RegisterUsecase(
      ref.read(registerRepositoryProvider),
    );

    final result = await registerUsecase(params);

    result.fold(
      (failure) =>
          MessagesService.showCustomSnackBar(failure.message, error: true),
      (user) => ref.read(appRouterProvider).go(homeScreen),
    );

    state = AsyncData(state.value!.copyWith(isLoading: false));
  }
}
