import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

abstract class DioFacade {
  /// Factory constructor to hide the implementation.
  static DioFacade create() => _DioFacadeImpl();

  /// Returns a configured Dio instance.
  Dio get dio;

  /// Rebuilds headers (for example, when the auth token changes).
  Future<void> refreshHeaders({String? token});
}

class _DioFacadeImpl implements DioFacade {
  late final Dio _dio;

  _DioFacadeImpl() {
    final timeout = const Duration(seconds: 30);
    _dio = Dio(
      BaseOptions(
        connectTimeout: timeout,
        receiveTimeout: timeout,
        headers: {
          'Accept': 'application/json',
          // 'Authorization': 'Bearer ${await SharedPrefHelper.getSecuredString(SharedPrefKeys.userToken)}', };
        },
      ),
    );

    _addInterceptors(_dio);
  }

  @override
  Dio get dio => _dio;

  void _addInterceptors(Dio dio) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );
  }

  @override
  Future<void> refreshHeaders({String? token}) async {
    final headers = <String, dynamic>{
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    _dio.options.headers = headers;
  }
}
