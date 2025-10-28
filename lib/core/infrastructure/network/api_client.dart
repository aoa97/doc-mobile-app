import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../modules/auth/data/models/login_request_body.dart';
import '../../../modules/auth/data/models/login_response.dart';
import '../../../modules/auth/data/models/register_request_body.dart';
import '../../presentation/utils/constants.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: AppConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST('/auth/login')
  Future<LoginResponse> login(
    @Body() LoginRequestBody loginRequestBody,
  );

  @POST('/auth/register')
  Future<LoginResponse> register(
    @Body() RegisterRequestBody registerRequestBody,
  );
}
