import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/pagination_model.dart';

class AllBrandFetchResponseModel {
  bool? success;
  String? message;
  List<BrandModel>? data;
  PaginationModel? pagination;
  DateTime? timestamp;

  AllBrandFetchResponseModel({
    this.success,
    this.message,
    this.data,
    this.pagination,
    this.timestamp,
  });

  factory AllBrandFetchResponseModel.fromJson(Map<String, dynamic> json) =>
      AllBrandFetchResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<BrandModel>.from(
                json["data"]!.map((x) => BrandModel.fromJson(x)),
              ),
        pagination: json["pagination"] == null
            ? null
            : PaginationModel.fromJson(json["pagination"]),
        timestamp: json["timestamp"] == null
            ? null
            : DateTime.parse(json["timestamp"]),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "pagination": pagination?.toJson(),
    "timestamp": timestamp?.toIso8601String(),
  };
}
