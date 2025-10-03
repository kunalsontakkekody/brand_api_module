import 'dart:async';
import 'dart:io';
import 'dart:developer' show log;

import 'package:brand_module_assignment/framework/provider/network/interceptor/my_interceptor.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/all_brand_fetch_response_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_create_response_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/error_model.dart';
import 'package:brand_module_assignment/framework/utils/app_enums/app_enums.dart';
import 'package:brand_module_assignment/ui/utils/app_snack_bar/app_snack_bar.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

abstract class BrandService {
  BrandService() {
    //dio.interceptors.insert(0, MyInterceptor(dio: dio));
    dio.interceptors.addAll([
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (str) => log(str.toString()),
      ),

      MyInterceptor(dio: dio),
      TestInter(),
    ]);
  }

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.1.113:3000",
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,

      connectTimeout: const Duration(seconds: 9),
      receiveTimeout: const Duration(seconds: 9),
      sendTimeout: const Duration(minutes: 1),
    ),
  );

  // ..interceptors.addAll([
  //    LogInterceptor(
  //      requestBody: true,
  //      responseBody: true,
  //      logPrint: (str) => log(str.toString()),
  //    ),
  // PrettyDioLogger(
  //   requestHeader: true,
  //   requestBody: true,
  //   responseHeader: true,
  //   logPrint: (str) => log(str.toString()),
  // ),
  //]);

  void dioExceptionHandler({required DioException de}) {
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

  void errorHandler({required Object e}) {
    //AppNetworkLoader.removeLoader();
    AppSnackBar.showMyCustomSnackBar(
      txt: e.toString(),
      snackInfo: SnackInfoEnum.failure,
    );
  }

  Future<List<BrandModel>> fetchAllBrands();

  Future<AllBrandFetchResponseModel?> fetchAllBrandsByLimitAndPageNo({
    required int pageNo,
    required int limit,
  });

  Future<BrandModel?> fetchBrandById({required int id});

  Future<BrandCreateUpdateResponseModel?> createBrand({
    required BrandModel brand,
  });

  Future<BrandCreateUpdateResponseModel?> updateBrand({
    required BrandModel brand,
  });

  Future<bool> deleteBrandById({required int id});

  Future<bool> uploadFileById({required int id, required File file});
}
