import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import '../../../../ui/utils/app_snack_bar/app_snack_bar.dart';
import '../../../repository/brand/model/error_model.dart';
import '../../../utils/app_enums/app_enums.dart';

class MyInterceptor implements Interceptor {
  final Dio dio;

  final Connectivity _connectivity = Connectivity();

  MyInterceptor({required this.dio});

  void _dioExceptionHandler({required DioException de}) {
    // AppNetworkLoader.removeLoader();
    if (de.response != null &&
        de.response?.data != null &&
        de.response?.data is Map) {
      ErrorModel er = ErrorModel.fromJson(de.response!.data);
      if (er.message != null) {
        AppSnackBar.showMyCustomSnackBar(
          txt: er.message!,
          snackInfo: SnackInfoEnum.failure,
        );
      } else if (er.error != null) {
        AppSnackBar.showMyCustomSnackBar(
          txt: er.error!,
          snackInfo: SnackInfoEnum.failure,
        );
      }
    }

    if (de.type == DioExceptionType.connectionError) {
      AppSnackBar.showMyCustomSnackBar(
        txt: "No internet connection",
        snackInfo: SnackInfoEnum.failure,
      );
    } else if (de.type == DioExceptionType.connectionTimeout) {
      AppSnackBar.showMyCustomSnackBar(
        txt: "Connection Time out",
        snackInfo: SnackInfoEnum.failure,
      );
    } else if (de.type == DioExceptionType.receiveTimeout) {
      AppSnackBar.showMyCustomSnackBar(
        txt: "Receiving Time out",
        snackInfo: SnackInfoEnum.failure,
      );
    } else if (de.type == DioExceptionType.sendTimeout) {
      AppSnackBar.showMyCustomSnackBar(
        txt: "Send Time out",
        snackInfo: SnackInfoEnum.failure,
      );
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print("THLOG ;In err");
    _dioExceptionHandler(de: err);
    if (err.type == DioExceptionType.connectionError &&
        err.error != null &&
        err.error is SocketException) {
      late StreamSubscription<List<ConnectivityResult>> subscription;
      subscription = _connectivity.onConnectivityChanged.listen((
        List<ConnectivityResult> result,
      ) async {
        if (result.contains(ConnectivityResult.wifi) ||
            result.contains(ConnectivityResult.ethernet) ||
            result.contains(ConnectivityResult.wifi)) {
          final Response response = await dio.request(
            err.requestOptions.path,
            data: err.requestOptions.data,
            cancelToken: err.requestOptions.cancelToken,
            onReceiveProgress: err.requestOptions.onReceiveProgress,
            onSendProgress: err.requestOptions.onSendProgress,
            queryParameters: err.requestOptions.queryParameters,
            options: Options(
              sendTimeout: err.requestOptions.sendTimeout,
              headers: err.requestOptions.headers,
            ),
          );
          handler.resolve(response);
        }
      });
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print("THLOG ;In req");
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // print("THLOG ;In response");
    // try {
    //   handler.reject(
    //     DioException(
    //       requestOptions: RequestOptions(path: "bjb"),
    //       type: DioExceptionType.badCertificate,
    //     ),
    //     true,
    //   );
    // } catch (e) {}
    handler.next(response);
  }
}

class TestInter extends Interceptor {}
