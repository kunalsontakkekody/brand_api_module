import 'dart:developer' show log;

import 'package:brand_module_assignment/framework/provider/network/interceptor/my_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  static final Duration _timeOut = Duration(milliseconds: 50000);

  final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: "http://192.168.1.113:3000",
            contentType: Headers.jsonContentType,
            responseType: ResponseType.json,
            connectTimeout: _timeOut,
            receiveTimeout: _timeOut,
            sendTimeout: _timeOut,
          ),
        )
        ..interceptors.addAll([
          // MyInterceptor(),
          PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseHeader: true,
            logPrint: (str) => log(str.toString()),
          ),
        ]);
}
