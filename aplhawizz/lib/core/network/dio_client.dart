import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' as getx;
import '../constants/api_endpoints.dart';
import '../storage/local_storage.dart';
import 'api_exception.dart';
import '../../controllers/auth_controller.dart';

class DioClient {
  final Dio _dio;

  DioClient() : _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      contentType: Headers.jsonContentType,
    ),
  ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = LocalStorage.getToken();
          
          // Verify if the path requires protection.
          // Login and register routes are public. Categories/products lists/details are public.
          final isPublicPath = options.path.contains('/auth/login') ||
              options.path.contains('/auth/register') ||
              (options.path.contains('/categories') && !options.path.contains('/add')) ||
              (options.path.contains('/products') && !options.path.contains('/add'));

          if (!isPublicPath) {
            if (token == null || token.isEmpty) {
              return handler.reject(
                DioException(
                  requestOptions: options,
                  error: 'You are not logged in. Please log in to get access.',
                  type: DioExceptionType.cancel,
                ),
              );
            }
          }

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          // Request Logging
          print('--> API REQUEST: ${options.method} ${options.baseUrl}${options.path}');
          print('Headers: ${options.headers}');
          if (options.data != null) {
            print('Body: ${options.data}');
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            print('<-- DIO RESPONSE');
            print('STATUS: ${response.statusCode}');
            print('DATA: ${response.data}');
            print('<-- END RESPONSE');
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          if (kDebugMode) {
            print('<-- DIO ERROR');
            print('URL: ${e.requestOptions.uri}');
            print('STATUS: ${e.response?.statusCode}');
            print('ERROR: ${e.message}');
            print('RESPONSE DATA: ${e.response?.data}');
            print('<-- END ERROR');
          }

          // Handle 401 Unauthorized globally
          if (e.response?.statusCode == 401) {
            await LocalStorage.clear();
            try {
              final authController = getx.Get.find<AuthController>();
              authController.logoutSilently();
            } catch (_) {}
            
            getx.Get.offAllNamed('/login');
            getx.Get.snackbar(
              "Session Expired",
              "Please log in again.",
              snackPosition: getx.SnackPosition.BOTTOM,
            );
          }
          
          return handler.next(e);
        },
      ),
    );
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
