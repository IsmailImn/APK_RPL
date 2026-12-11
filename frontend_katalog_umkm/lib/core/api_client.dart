import 'package:dio/dio.dart';
import '../core/config.dart';

class ApiClient {
  static final Dio dio = Dio(BaseOptions(
    baseUrl: AppConfig.baseApi,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {'Accept':'application/json'},
  ));
}