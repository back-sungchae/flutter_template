// lib/core/network/app_interceptor.dart
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../storage/token_store_provider.dart';

final appInterceptorProvider = Provider<InterceptorsWrapper>((ref) {
  final tokenStore = ref.read(tokenStoreProvider);

  // refresh 요청에 사용할, 인터셉터 없는 별도 Dio
  final refreshDio = Dio(
    BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      responseType: ResponseType.json,
    ),
  );

  // 단순 플래그: 한 요청 내에서만 사용
  bool isRefreshing = false;

  Future<void> refreshTokens() async {
    if (isRefreshing) return;
    isRefreshing = true;

    try {
      final refreshTokenValue = await tokenStore.readRefreshToken();
      if (refreshTokenValue == null) {
        throw Exception('No refresh token');
      }

      final res = await refreshDio.post(
        '/auth/refresh',
        data: {'refreshToken': refreshTokenValue},
      );

      final newAccess = res.data['accessToken'] as String?;
      final newRefresh = res.data['refreshToken'] as String?;

      if (newAccess == null || newRefresh == null) {
        throw Exception('Invalid refresh response');
      }

      await tokenStore.saveTokens(
        accessToken: newAccess,
        refreshToken: newRefresh,
      );
    } finally {
      isRefreshing = false;
    }
  }

  return InterceptorsWrapper(
    onRequest: (options, handler) async {
      final accessToken = await tokenStore.readAccessToken();
      if (accessToken != null) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
      return handler.next(options);
    },

    onError: (DioException e, handler) async {
      // accessToken 만료 케이스
      if (e.response?.statusCode == 401) {
        final refreshToken = await tokenStore.readRefreshToken();
        if (refreshToken == null) {
          await tokenStore.clearTokens();
          return handler.next(e);
        }

        try {
          // 1) 토큰 재발급 시도
          await refreshTokens();

          // 2) 새 accessToken으로 원래 요청 다시 보내기
          final newAccess = await tokenStore.readAccessToken();
          if (newAccess == null) {
            await tokenStore.clearTokens();
            return handler.next(e);
          }

          final requestOptions = e.requestOptions;

          final retryOptions = Options(
            method: requestOptions.method,
            headers: {
              ...requestOptions.headers,
              'Authorization': 'Bearer $newAccess',
            },
            responseType: requestOptions.responseType,
            contentType: requestOptions.contentType,
            followRedirects: requestOptions.followRedirects,
            validateStatus: requestOptions.validateStatus,
            receiveDataWhenStatusError:
            requestOptions.receiveDataWhenStatusError,
          );

          final retryDio = Dio(
            BaseOptions(
              baseUrl: requestOptions.baseUrl,
              connectTimeout: requestOptions.connectTimeout,
              receiveTimeout: requestOptions.receiveTimeout,
            ),
          );

          final response = await retryDio.request(
            requestOptions.path,
            data: requestOptions.data,
            queryParameters: requestOptions.queryParameters,
            options: retryOptions,
          );

          return handler.resolve(response);
        } catch (_) {
          // refresh 실패
          await tokenStore.clearTokens();
          return handler.next(e);
        }
      }

      return handler.next(e);
    },
  );
});
