import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'cache_constants.dart';
import 'cache_helper.dart';

/// 🧩 Dio Helper Singleton لإدارة الطلبات والتوكن
class DioHelper {
  // 🟢 Singleton
  static final DioHelper instance = DioHelper._internal();
  factory DioHelper() => instance;
  DioHelper._internal();

  static Dio? _dio;
  static bool _isRefreshing = false;

  /// 📍 Callback يتم استدعاؤه عند انتهاء صلاحية التوكن
  static VoidCallback? onTokenExpired;

  /// 🔧 تهيئة Dio مرة واحدة فقط
  static Future<Dio> getDio() async {
    if (_dio != null) return _dio!;

    final token = await CacheHelper().getSecureUserToken();

    _dio = Dio(
      BaseOptions(
        baseUrl: CacheConstants.baseUrl,
        headers: {
          'Accept': 'application/json',
          if (token != null && token.isNotEmpty)
            'Authorization': 'Bearer $token',
        },
        connectTimeout: const Duration(minutes: 1),
        receiveTimeout: const Duration(minutes: 1),
        sendTimeout: const Duration(minutes: 5),
      ),
    );

    // 🟣 Logger للتصحيح أثناء التطوير
    _dio!.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
      ),
    );

    // 🟠 Interceptor لتجديد التوكن عند 401
    _dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await CacheHelper().getSecureUserToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException error, handler) async {
          final isUnauthorized = error.response?.statusCode == 401;
          final isNotRefreshing =
              !_isRefreshing && error.requestOptions.path != CacheConstants.refreshTokenPath;

          if (isUnauthorized && isNotRefreshing) {
            _isRefreshing = true;

            try {
              final newToken = await _refreshToken();

              if (newToken != null) {
                await CacheHelper().setSecureData(
                  key: CacheConstants.token,
                  value: newToken,
                );

                final newRequest = error.requestOptions;
                newRequest.headers['Authorization'] = 'Bearer $newToken';

                final retryResponse = await _dio!.fetch(newRequest);
                _isRefreshing = false;

                return handler.resolve(retryResponse);
              } else {
                _isRefreshing = false;
                onTokenExpired?.call();
              }
            } catch (_) {
              _isRefreshing = false;
              onTokenExpired?.call();
            }
          }

          return handler.next(error);
        },
      ),
    );

    return _dio!;
  }

  /// 🔁 تجديد التوكن من السيرفر
  static Future<String?> _refreshToken() async {
    try {
      final refreshToken = await CacheHelper().getSecureUserToken();
      if (refreshToken == null || refreshToken.isEmpty) return null;

      final tempDio = Dio(BaseOptions(baseUrl: CacheConstants.baseUrl));
      final response = await tempDio.post(
        CacheConstants.refreshTokenPath,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200 && response.data['token'] != null) {
        return response.data['token'];
      }
    } catch (_) {}
    return null;
  }

  // 🟡 POST
  Future<ResponseData> sendData({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    final dio = await getDio();

    try {
      final response = await dio.post(
        endPoint,
        data: FormData.fromMap(data ?? {}),
      );

      return ResponseData.success(response, response.data['message']);
    } on DioException catch (ex) {
      return ResponseData.error(ex);
    }
  }

  // 🟡 GET
  Future<ResponseData> getData({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    final dio = await getDio();

    try {
      final response = await dio.get(endPoint, queryParameters: data);
      return ResponseData.success(response, response.data['message']);
    } on DioException catch (ex) {
      return ResponseData.error(ex);
    }
  }

  // 🟡 PUT
  Future<ResponseData> updateData({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    final dio = await getDio();

    try {
      final response = await dio.put(endPoint, data: data);
      return ResponseData.success(response, response.data['message']);
    } on DioException catch (ex) {
      return ResponseData.error(ex);
    }
  }

  // 🟡 DELETE
  Future<ResponseData> deleteData({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    final dio = await getDio();

    try {
      final response = await dio.delete(endPoint, data: data);
      return ResponseData.success(response, response.data['message']);
    } on DioException catch (ex) {
      return ResponseData.error(ex);
    }
  }

  /// 🖼️ تحويل مسار الصورة إلى MultipartFile
  static MultipartFile convertPathToMultiPart({required String imagePath}) {
    return MultipartFile.fromFileSync(
      imagePath,
      filename: imagePath.split('/').last,
    );
  }
}

/// ✅ كلاس موحد لنتائج الـ API
class ResponseData {
  final String message;
  final bool isSuccess;
  final Response? response;

  ResponseData({
    required this.message,
    required this.isSuccess,
    this.response,
  });

  factory ResponseData.success(Response response, String? message) =>
      ResponseData(
        message: message ?? '',
        isSuccess: true,
        response: response,
      );

  factory ResponseData.error(DioException ex) => ResponseData(
    message: ex.response?.data['message'] ?? 'Connection Error!',
    isSuccess: false,
    response: ex.response,
  );
}