import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/configs/configs.dart';

import 'package:top_jobs_flutter/core/failure.dart';
import 'package:top_jobs_flutter/features/auth/domain/entities/entities.dart';
import 'package:top_jobs_flutter/features/auth/domain/usecases/usecases.dart';
import 'package:top_jobs_flutter/features/auth/domain/usecases/verify_status_usecase.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/login/login_repository_provider.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/register/register_repository_provider.dart';
import 'package:top_jobs_flutter/features/auth/presentation/ui/helpers/helpers.dart';

import '../../domain/helpers/helpers.dart';
import 'auth_status/verify_status_repository.dart';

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
      (failure) {
        MessagesService.showCustomSnackBar(failure.message, error: true);
        _setAuthStatusWhenError(failure);
      },
      (user) {
        _setAuthStatusWhenSuccess(user);
        ref.read(appRouterProvider).go(homeScreen);
      },
    );
  }

  Future<void> register(RegisterParams params) async {
    state = AsyncData(state.value!.copyWith(isLoading: true));

    final registerUsecase = RegisterUsecase(
      ref.read(registerRepositoryProvider),
    );

    final result = await registerUsecase(params);

    result.fold(
      (failure) {
        MessagesService.showCustomSnackBar(failure.message, error: true);

        _setAuthStatusWhenError(failure);
      },
      (user) {
        _setAuthStatusWhenSuccess(user);
        ref.read(appRouterProvider).go(homeScreen);
      },
    );
  }

  Future<void> verifyStatus() async {
    state = AsyncData(
      state.value!.copyWith(isLoading: true, authStatus: AuthStatus.checking),
    );
    final verifyStatusUsecase = VerifyStatusUsecase(
      ref.read(verifyStatusRepositoryProvider),
    );

    final result = await verifyStatusUsecase();

    result.fold(
      (failure) {
        _setAuthStatusWhenError(failure);

        ref.read(appRouterProvider).go(introScreen);
      },
      (user) {
        _setAuthStatusWhenSuccess(user);

        ref.read(appRouterProvider).go(homeScreen);
      },
    );
  }

  void _setAuthStatusWhenSuccess(UserEntity user) {
    state = AsyncData(
      state.value!.copyWith(
        isLoading: false,
        authStatus: AuthStatus.authenticated,
        userEntity: user,
        failure: null,
      ),
    );
  }

  void _setAuthStatusWhenError(Failure? failure) {
    state = AsyncData(
      state.value!.copyWith(
        isLoading: false,
        authStatus: AuthStatus.notAuthenticated,
        userEntity: null,
        failure: failure,
      ),
    );
  }
}
