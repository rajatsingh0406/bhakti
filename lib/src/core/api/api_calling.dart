import 'package:bhakti_bhav/src/core/api/api_log_unterceptor.dart';
import 'package:bhakti_bhav/src/core/api/app_constant.dart';
import 'package:bhakti_bhav/src/core/network/network_info.dart';
import 'package:bhakti_bhav/src/core/utils/enum.dart';
import 'package:bhakti_bhav/src/core/utils/logger.dart';
import 'package:dio/dio.dart';

// class ApiCalling {
//   late Dio _dio;
//   final NetworkInfo _networkInfo = NetworkInfo();

//   Future<CustomResponse> callApi(
//       {required ApiTypes apiTypes,
//       required String url,
//       String? referer,
//       Object? data,
//       String? token,
//       Map<String, String?>? optionalHeader,
//       ResponseType? responseType}) async {
//     final bool isConnected = await _networkInfo.isConnected();
//     if (!isConnected) {
//       return CustomResponse(error: CustomException.noInternet.message);
//     }

//     try {
//       Response<dynamic> response;
//       _initDio(token: token, responseType: responseType, optionalHeader: {
//         'Authorization': 'Bearer $token'
//       });
//       switch (apiTypes) {
//         case ApiTypes.get:
//           response = await _dio.get(url);
//           break;
//         case ApiTypes.post:
//           response = await _dio.post(url, data: data);
//           break;
//         case ApiTypes.patch:
//           response = await _dio.patch(url, data: data);
//           break;
//         case ApiTypes.delete:
//           response = await _dio.delete(url, data: data);
//           break;
//       }
//       return CustomResponse(
//           response: response, statusCode: response.statusCode);
//     } on DioException catch (e) {
//       if (e.type == DioExceptionType.connectionError ||
//           e.response?.statusCode == 500) {
//         return CustomResponse(
//             error: CustomException.serverError.message,
//             statusCode: e.response?.statusCode);
//       }
//       if (e.type == DioExceptionType.connectionTimeout ||
//           e.type == DioExceptionType.sendTimeout ||
//           e.type == DioExceptionType.receiveTimeout) {
//         return CustomResponse(
//             error: CustomException.timeOutError.message,
//             statusCode: e.response?.statusCode);
//       }
//       if (e.response != null) {
//         return CustomResponse(
//             response: e.response, statusCode: e.response?.statusCode);
//       } else {
//         return CustomResponse();
//       }
//     }
//   }

//   void _initDio(
//       {required String? token,
//       required Map<String, String?>? optionalHeader,
//       required ResponseType? responseType}) {
//     // String? authorization;
//     // authorization = token;
//     late Map<String, String?> header;
//     if (optionalHeader != null) {
//       header = optionalHeader;
//     }
//     final BaseOptions options = BaseOptions(
//         baseUrl: AppConstant.baseUrl,
//         receiveTimeout: const Duration(seconds: 100),
//         connectTimeout: const Duration(seconds: 100),
//         headers: header,
//         responseType: responseType ?? ResponseType.json);
//     _dio = Dio(options);
//     if (Logger.mode == LogMode.debug) {
//       _dio.interceptors.add(LoggerInterceptor());
//     }
//   }
// }

class ApiCalling {
  final Dio _dio;
  final NetworkInfo _networkInfo = NetworkInfo();

  ApiCalling()
    : _dio = Dio(
        BaseOptions(
          baseUrl: AppConstant.baseUrl,
          connectTimeout: const Duration(seconds: 100),
          receiveTimeout: const Duration(seconds: 100),
          responseType: ResponseType.json,
        ),
      ) {
    if (Logger.mode == LogMode.debug) {
      _dio.interceptors.add(LoggerInterceptor());
    }
  }

  /// Add / update headers dynamically for a single request
  Options _getRequestOptions({
    String? token,
    Map<String, String?>? optionalHeader,
    ResponseType? responseType,
  }) {
    final headers = {
      if (token != null) 'Authorization': 'Bearer $token',
      ...?optionalHeader,
    };

    return Options(
      headers: headers,
      responseType: responseType ?? ResponseType.json,
    );
  }

  Future<CustomResponse> callApi({
    required ApiTypes apiTypes,
    required String url,
    Object? data,
    String? token,
    Map<String, String?>? optionalHeader,
    ResponseType? responseType,
  }) async {
    // Network check
    final bool isConnected = await _networkInfo.isConnected();
    if (!isConnected) {
      return CustomResponse(error: CustomException.noInternet.message);
    }

    try {
      Response<dynamic> response;

      final options = _getRequestOptions(
        token: token,
        optionalHeader: optionalHeader,
        responseType: responseType,
      );

      switch (apiTypes) {
        case ApiTypes.get:
          response = await _dio.get(url, options: options);
          break;
        case ApiTypes.post:
          response = await _dio.post(url, data: data, options: options);
          break;
        case ApiTypes.patch:
          response = await _dio.patch(url, data: data, options: options);
          break;
        case ApiTypes.delete:
          response = await _dio.delete(url, data: data, options: options);
        case ApiTypes.put:
          response = await _dio.put(url, data: data, options: options);
          break;
      }

      return CustomResponse(
        response: response,
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      return _handleDioError(e);
    }
  }

  CustomResponse _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.response?.statusCode == 500) {
      return CustomResponse(
        error: CustomException.serverError.message,
        statusCode: e.response?.statusCode,
      );
    }

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return CustomResponse(
        error: CustomException.timeOutError.message,
        statusCode: e.response?.statusCode,
      );
    }

    if (e.response != null) {
      return CustomResponse(
        response: e.response,
        statusCode: e.response?.statusCode,
      );
    }

    return CustomResponse();
  }
}

class CustomResponse {
  CustomResponse({
    this.response,
    this.statusCode,
    this.error = 'Something Went Wrong',
  });

  final Response<dynamic>? response;
  final int? statusCode;
  String error;

  static fromJson(data) {}
}
