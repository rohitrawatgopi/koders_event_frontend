import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:student/hivemain.dart';
import 'package:student/network/api_endpoints.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        headers: {HttpHeaders.contentTypeHeader: ContentType.json.mimeType},
        responseType: ResponseType.json,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 30),
        validateStatus: (status) => status != null && status < 500,
      ),
    );

    // Add interceptor to automatically add token
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await AuthService.getToken();
          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
      ),
    );

    // Pretty Dio Logger
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        maxWidth: 90,
        logPrint: (object) => print('\x1B[33m$object\x1B[0m'),
      ),
    );
  }

  Future<Response<dynamic>> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      log("📩 GET Response: ${response.data}");
      return response;
    } on DioException catch (e) {
      log("🔥 GET Error: $e");
      rethrow;
    }
  }

  Future<Response<dynamic>> post(
    String url, {
    data,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: data,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      log("📩 POST Response: ${response.data}");
      return response;
    } on DioException catch (e) {
      log("🔥 POST Error: $e");
      rethrow;
    }
  }

  /// * PUT
  Future<Response<dynamic>> put(
    String url, {
    data,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.put(
        url,
        data: data,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      log("📩 PUT Response: ${response.data}");
      return response;
    } on DioException catch (e) {
      log("🔥 PUT Error: $e");
      rethrow;
    }
  }

  /// * DELETE
  Future<Response<dynamic>> delete(
    String url, {
    data,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
        url,
        data: data,
        options: options,
        cancelToken: cancelToken,
      );
      log("📩 DELETE Response: ${response.data}");
      return response;
    } on DioException catch (e) {
      log("🔥 DELETE Error: $e");
      rethrow;
    }
  }
}
