import '../../../../core/infrastructure/network/api_error_handler.dart';
import '../../../../core/infrastructure/network/api_result.dart';
import '../data_sources/auth_local_data_source.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/login_request_body.dart';
import '../models/login_response.dart';
import '../models/register_request_body.dart';

final class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepository({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  Future<ApiResult<LoginResponse>> login(LoginRequestBody loginRequestBody) async {
    final response = await _remoteDataSource.login(loginRequestBody);

    return response.when(
      success: (loginResponse) async {
        final token = loginResponse.userData?.token;

        if (token == null) return ApiResult.failure(ErrorHandler.handle(null));

        await _localDataSource.saveToken(token);

        return ApiResult.success(loginResponse);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<LoginResponse>> register(RegisterRequestBody registerRequestBody) async {
    final response = await _remoteDataSource.register(registerRequestBody);

    return response.when(
      success: (registerResponse) async {
        final token = registerResponse.userData?.token;

        if (token == null) return ApiResult.failure(ErrorHandler.handle(null));

        await _localDataSource.saveToken(token);

        return ApiResult.success(registerResponse);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<void> logout() async => _localDataSource.deleteToken();

  Future<bool> isLoggedIn() async => _localDataSource.getToken().then((token) => token != null);
}
