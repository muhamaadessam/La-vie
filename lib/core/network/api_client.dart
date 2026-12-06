import 'package:dio/dio.dart';
import 'package:la_vie/Shared/Network/Remote/constant.dart';

/// Thin HTTP wrapper around Dio. Feature data sources depend on this instead of
/// creating their own Dio instances.
class ApiClient {
  ApiClient({Dio? dio}) : _dio = dio ?? _createDio();

  final Dio _dio;

  static Dio _createDio() {
    return Dio(
      BaseOptions(
        baseUrl: url,
        headers: {'Content-Type': 'application/json'},
        // Dio 4.x expects timeouts as milliseconds (int).
        connectTimeout: 15000,
        receiveTimeout: 15000,
        receiveDataWhenStatusError: true,
      ),
    );
  }

  Future<Response<dynamic>> post(String path, {Object? data}) {
    return _dio.post<dynamic>(path, data: data);
  }
}
