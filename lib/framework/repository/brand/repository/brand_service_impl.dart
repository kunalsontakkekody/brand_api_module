import 'dart:io';

import 'package:brand_module_assignment/framework/repository/brand/model/all_brand_fetch_response_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_create_response_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as path;
import '../contracts/brand_service.dart';

class BrandServiceImpl extends BrandService {
  @override
  Future<List<BrandModel>> fetchAllBrands() async {
    try {
      Response response = await dio.get("/api/brands");
      if (response.statusCode == 200) {
        return List.generate(response.data["data"].length, (i) {
          return BrandModel.fromJson(
            response.data["data"][i] as Map<String, dynamic>,
          );
        });
      }
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return [];
  }

  @override
  Future<AllBrandFetchResponseModel?> fetchAllBrandsByLimitAndPageNo({
    required int pageNo,
    required int limit,
  }) async {
    try {
      Response response = await dio.get(
        "/api/brands",
        queryParameters: {"page": pageNo, "limit": limit},
      );
      if (response.statusCode == 200) {
        print("bfdfdd=========1");
        return AllBrandFetchResponseModel.fromJson(response.data);
        // return List.generate(response.data["data"].length, (i) {
        //   return BrandModel.fromJson(
        //     response.data["data"][i] as Map<String, dynamic>,
        //   );
        // });
      }
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return null;
  }

  @override
  Future<BrandModel?> fetchBrandById({required int id}) async {
    try {
      Response response = await dio.get("/api/brands/$id");
      if (response.statusCode == 200) {
        return BrandModel.fromJson(
          response.data["data"] as Map<String, dynamic>,
        );
      }
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return null;
  }

  @override
  Future<BrandCreateUpdateResponseModel?> createBrand({
    required BrandModel brand,
  }) async {
    try {
      Response response = await dio.post(
        "/api/brands",
        data: brand.toJsonForCreate(),
      );
      if (response.statusCode == 201) {
        return BrandCreateUpdateResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
      }
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return null;
  }

  @override
  Future<BrandCreateUpdateResponseModel?> updateBrand({
    required BrandModel brand,
  }) async {
    try {
      Response response = await dio.put(
        "/api/brands/${brand.id}",
        data: brand.toJson(),
      );
      if (response.statusCode == 200) {
        return BrandCreateUpdateResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
      }
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return null;
  }

  @override
  Future<bool> deleteBrandById({required int id}) async {
    try {
      Response response = await dio.delete("/api/brands/$id");
      if (response.statusCode == 200) {
        return true;
      }
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return false;
  }

  @override
  Future<bool> uploadFileById({required int id, required File file}) async {
    try {
      FormData formData = FormData.fromMap({
        "logo": await MultipartFile.fromFile(
          file.path,
          filename: path.basename(file.path),
        ),
      });
      Response response = await dio.post(
        "/api/brands/$id/upload-logo",
        data: formData,
        options: Options(contentType: Headers.multipartFormDataContentType),
      );
      return true;
    } on DioException catch (de) {
      dioExceptionHandler(de: de);
    } catch (e) {
      errorHandler(e: e);
    }
    return false;
  }
}
