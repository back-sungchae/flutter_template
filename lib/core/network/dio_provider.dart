// lib/core/network/dio_client.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import 'app_interceptor.dart';

/// Dio를 감싼 HttpClient Helper
class HttpClient {
  final Dio dio;
  HttpClient(this.dio);

  // 필요 시 외부에서 raw Dio 접근
  Dio get raw => dio;

  Future<Response<T>> get<T>(
      String path, {
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return dio.get<T>(
      path,
      queryParameters: query,
      options: options,
    );
  }

  Future<Response<T>> post<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return dio.post<T>(
      path,
      data: data,
      queryParameters: query,
      options: options,
    );
  }

  Future<Response<T>> put<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return dio.put<T>(
      path,
      data: data,
      queryParameters: query,
      options: options,
    );
  }

  Future<Response<T>> delete<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        Options? options,
      }) {
    return dio.delete<T>(
      path,
      data: data,
      queryParameters: query,
      options: options,
    );
  }
}

/// 메인 Dio + Interceptor 포함 HttpClient Provider
final dioProvider = Provider<HttpClient>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      responseType: ResponseType.json,
    ),
  );

  dio.interceptors.add(ref.read(appInterceptorProvider));

  return HttpClient(dio);
});