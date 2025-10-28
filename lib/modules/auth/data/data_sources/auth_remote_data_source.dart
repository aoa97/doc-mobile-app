import 'package:doc_app/modules/auth/data/models/register_request_body.dart';

import '../../../../core/infrastructure/network/api_client.dart';
import '../../../../core/infrastructure/network/api_error_handler.dart';
import '../../../../core/infrastructure/network/api_result.dart';
import '../models/login_request_body.dart';
import '../models/login_response.dart';

final class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  Future<ApiResult<LoginResponse>> login(LoginRequestBody loginRequestBody) async {
    try {
      final response = await _apiClient.login(loginRequestBody);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ErrorHandler.handle(errro));
    }
  }

  Future<ApiResult<LoginResponse>> register(RegisterRequestBody registerRequestBody) async {
    try {
      final response = await _apiClient.register(registerRequestBody);
      return ApiResult.success(response);
    } catch (errro) {
      return ApiResult.failure(ErrorHandler.handle(errro));
    }
  }
}
