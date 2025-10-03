import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';

class BrandCreateUpdateResponseModel {
  bool? success;
  String? message;
  BrandModel? data;
  DateTime? timestamp;

  BrandCreateUpdateResponseModel({
    this.success,
    this.message,
    this.data,
    this.timestamp,
  });

  factory BrandCreateUpdateResponseModel.fromJson(Map<String, dynamic> json) =>
      BrandCreateUpdateResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : BrandModel.fromJson(json["data"]),
        timestamp: json["timestamp"] == null
            ? null
            : DateTime.parse(json["timestamp"]),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
    "timestamp": timestamp?.toIso8601String(),
  };
}
