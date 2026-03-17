import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  final String apiKey = 'zkqNrDR64OwELtmGlChlnKN2jQ99nK4bcxy8Nrbl'; 

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['X-Api-Key'] = apiKey;
    
    print('REQUEST[${options.method}] => PATH: ${options.path}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('ERROR[${err.message}] => PATH: ${err.requestOptions.path}');
    super.onError(err, handler);
  }
}