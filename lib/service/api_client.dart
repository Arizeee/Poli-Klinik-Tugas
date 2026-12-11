import 'package:dio/dio.dart';

import '../helpers/user_info.dart';
import 'api_config.dart';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

class ApiClient {
  static final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: '${ApiConfig.baseUrl}/',
            connectTimeout: ApiConfig.timeout,
            receiveTimeout: ApiConfig.timeout,
            sendTimeout: ApiConfig.timeout,
            headers: ApiConfig.headers,
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) async {
              final token = await UserInfo.getToken();
              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
              } else {
                options.headers.remove('Authorization');
              }
              handler.next(options);
            },
          ),
        );

  static String _path(String path) =>
      path.startsWith('/') ? path.substring(1) : path;

  static Future<dynamic> get(String path) =>
      _kirim(() => _dio.get(_path(path)));

  static Future<dynamic> post(String path, Map<String, dynamic> data) =>
      _kirim(() => _dio.post(_path(path), data: data));

  static Future<dynamic> put(String path, Map<String, dynamic> data) =>
      _kirim(() => _dio.put(_path(path), data: data));

  static Future<dynamic> delete(String path) =>
      _kirim(() => _dio.delete(_path(path)));

  static Future<dynamic> _kirim(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      final response = await request();
      return response.data;
    } on DioException catch (error) {
      final body = error.response?.data;
      if (body is Map) {
        final errors = body['errors'];
        if (errors is Map && errors.isNotEmpty) {
          final messages = errors.values
              .expand((value) => value is List ? value : [value])
              .map((value) => value.toString())
              .join('\n');
          throw ApiException(messages);
        }
        if (body['message'] != null) {
          throw ApiException(body['message'].toString());
        }
      }

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        throw const ApiException('Server tidak merespons. Coba lagi.');
      }
      if (error.type == DioExceptionType.connectionError) {
        throw const ApiException(
          'Tidak dapat terhubung ke server. Pastikan Laravel berjalan dan '
          'alamat di api_config.dart sudah benar.',
        );
      }
      final status = error.response?.statusCode;
      throw ApiException(
        status == null
            ? 'Permintaan ke server gagal.'
            : 'Terjadi kesalahan (kode $status).',
      );
    }
  }
}
