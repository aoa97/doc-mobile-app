import 'package:doc_app/core/infrastructure/network/api_result.dart';
import 'package:doc_app/modules/auth/data/models/register_request_body.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/infrastructure/network/api_error_model.dart';
import '../../data/models/login_request_body.dart';
import '../../data/repository/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepo;

  AuthCubit({
    required AuthRepository authRepo,
  }) : _authRepo = authRepo,
       super(AuthState.initial());

  /// This method is called when the app starts. It checks if the user is already logged in
  /// and emits the AuthState [authenticated/unauthenticated] accordingly.
  void onAppStart() async {
    bool isLoggedIn = await _authRepo.isLoggedIn();
    isLoggedIn ? emit(AuthState.authenticated()) : emit(AuthState.unauthenticated());
  }

  Future<void> login(LoginRequestBody body) async {
    emit(const AuthState.loading());

    final response = await _authRepo.login(body);

    response.when(
      success: (_) => emit(AuthState.authenticated()),
      failure: (error) {
        final errorModel = error.apiErrorModel;

        emit(
          AuthState.error(
            message: error.apiErrorModel.message ?? '',
            fieldErrors: errorModel is MultiApiErrorModel ? errorModel.errors! : null,
          ),
        );
      },
    );
  }

  Future<void> register(RegisterRequestBody body) async {
    emit(const AuthState.loading());

    final response = await _authRepo.register(body);

    response.when(
      success: (_) => emit(AuthState.authenticated()),
      failure: (error) {
        final errorModel = error.apiErrorModel;

        emit(
          AuthState.error(
            message: errorModel.message ?? '',
            fieldErrors: errorModel is MultiApiErrorModel ? errorModel.errors! : null,
          ),
        );
      },
    );
  }

  Future logout() async {
    await _authRepo.logout();
    emit(AuthState.unauthenticated());
  }

  @override
  void onChange(Change<AuthState> change) {
    if (kDebugMode) {
      print('AuthCubit state changed: ${change.currentState} -> ${change.nextState}');
    }
    super.onChange(change);
  }
}
