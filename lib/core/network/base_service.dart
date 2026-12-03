import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/util/utils.dart';


class DioFactory {
  factory DioFactory() {
    return _instance;
  }

  DioFactory._constructor() {
    instance = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        // 60 secs
        receiveTimeout: const Duration(seconds: 60),
        // 60 secs
        sendTimeout: const Duration(seconds: 120),
        // 60 secs
        contentType: Headers.jsonContentType,
      ),
    );
  }

  late final Dio instance;

  static final DioFactory _instance = DioFactory._constructor();
}

mixin BaseService {
  static DateTime? lastInternetToastVisible;

  @protected
  Future<void> apiRequest({
    required String url,
    required ApiMethod method,
    required void Function(dynamic response) onSuccess,
    required void Function(dynamic error) onError,
    JSON? queries,
    dynamic content,
    Options? options,
    bool isAuthorization = true,
    bool checkInternet = true,
    String? accessToken,
    CancelToken? cancelToken,
  }) async {
    Response<dynamic>? response;
    final dio = DioFactory().instance;

    try {
      // if (checkInternet) {
      //   final status = await Helpers.isInternetAvailable();
      //   lastInternetToastVisible ??= DateTime.now();
      //
      //   if (!status) {
      //     if (DateTime.now().difference(lastInternetToastVisible!) > const Duration(seconds: 5)) {
      //       lastInternetToastVisible = DateTime.now();
      //       Utils.showToast(S.current.checkInternet);
      //     }
      //     onError.call('No Internet');
      //     return;
      //   }
      // }

      // if (isAuthorization) {
      //   if (StringUtils.isNotNullOrEmpty(accessToken)) {
      //     dio.options.headers['authorization'] = 'Bearer $accessToken';
      //   } else {
      //     if (StringUtils.isNotNullOrEmpty(Settings.authToken)) {
      //       dio.options.headers['authorization'] = 'Bearer ${Settings.authToken}';
      //     } else {
      //       return;
      //     }
      //   }
      // }

      switch (method) {
        case ApiMethod.get:
          response = await dio.get(url, queryParameters: queries, options: options, cancelToken: cancelToken);
        case ApiMethod.delete:
          response = await dio.delete(url, queryParameters: queries, options: options, cancelToken: cancelToken);
        case ApiMethod.post:
          response =
          await dio.post(url, data: content, queryParameters: queries, options: options, cancelToken: cancelToken);
        case ApiMethod.put:
          response = await dio.put(url, data: content, queryParameters: queries, options: options, cancelToken: cancelToken);
        case ApiMethod.patch:
          response =
          await dio.patch(url, data: content, queryParameters: queries, options: options, cancelToken: cancelToken);
      }

      if (kDebugMode) {
        _setLog(method: method, response: response, content: content);
      }
      onSuccess.call(response.data);
    } on DioException catch (e) {
      response = e.response;

      if (e.type
      case DioExceptionType.connectionTimeout || DioExceptionType.receiveTimeout || DioExceptionType.sendTimeout) {
        Utils.showToast('Connection timed out.');

        // log to firebase
        if (response != null) {
          _recordLog(method: method, response: response, content: content);
        } else {
          final message = 'api: Connection timed out\n\nUrl: $url\nQueries: ${jsonEncode(queries)}\nData: $content';
          // unawaited(FirebaseCrashlytics.instance.log(message));
        }
      }

      if (response == null || CancelToken.isCancel(e)) {
        onError.call(null);

        final message = 'api: Response is getting null\n\nUrl: $url\nQueries: ${jsonEncode(queries)}\nData: $content';
        // unawaited(FirebaseCrashlytics.instance.log(message));
        return;
      }

      if (kDebugMode) {
        _setLog(method: method, response: response, content: content);
      }

      // If unauthorized then logout the user.
      if (response.statusCode == HttpStatus.unauthorized) {
        onError.call(null);
        _recordLog(method: method, response: response, content: content);

        // Utils.showToast('Session expired! Please login again.');
        // await AppUtils.logoutUser();
        return;
      }

      if (response.statusCode == HttpStatus.notFound || response.statusCode.toString().startsWith('5')) {
        onError.call(null);
        _recordLog(method: method, response: response, content: content);

        Utils.showToast('Something went wrong! Please try again.');
      } else if (response.statusCode.toString().startsWith('4') || response.statusCode == HttpStatus.noContent) {
        onError.call(response.data);
        _recordLog(method: method, response: response, content: content);
      }
    }
  }

  void _setLog({required ApiMethod method, required Response<dynamic> response, dynamic content}) {
    var message = '';

    if (method == ApiMethod.post || method == ApiMethod.put || method == ApiMethod.patch) {
      message = '''
          Url: ${response.realUri}
          Status code: ${response.statusCode}
          Headers: ${response.requestOptions.headers}
          Request:${content is JSON ? jsonEncode(content) : content}
          Response: ${jsonEncode(response.data)}
        ''';
    } else {
      message = '''
          Url: ${response.realUri}
          Status code: ${response.statusCode}
          Headers: ${response.requestOptions.headers}
          Response: ${jsonEncode(response.data)}
        ''';
    }
    log(message);
  }

  void _recordLog({required ApiMethod method, required Response<dynamic> response, dynamic content}) {
    var message = '';

    final url = response.realUri;
    final statusCode = response.statusCode;
    final headers = response.requestOptions.headers;
    final data = jsonEncode(response.data);
    final request = content is JSON ? jsonEncode(content) : content;

    if (method == ApiMethod.post || method == ApiMethod.put) {
      message = 'Url: $url\nStatus code: $statusCode\nHeaders: $headers\nRequest: $request\nResponse: $data';
    } else {
      message = 'Url: $url\nStatus code: $statusCode\nHeaders: $headers\nResponse: $data';
    }
    // FirebaseCrashlytics.instance.log(message);
  }

  String? getErrorMessage(dynamic error) {
    if (error is JSON) {
      return error['message'] as String? ?? error['error'] as String?;
    } else {
      return error as String?;
    }
  }
}



enum ApiMethod { post, get, put, delete, patch }
typedef JSON = Map<String, dynamic>;
