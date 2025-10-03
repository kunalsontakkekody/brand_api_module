class ErrorModel {
  bool? success;
  String? message;
  String? error;
  DateTime? timestamp;

  ErrorModel({this.success, this.message, this.error, this.timestamp});

  factory ErrorModel.fromJson(Map<String, dynamic> json) => ErrorModel(
    success: json["success"],
    message: json["message"],
    error: json["error"],
    timestamp: json["timestamp"] == null
        ? null
        : DateTime.parse(json["timestamp"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "error": error,
    "timestamp": timestamp?.toIso8601String(),
  };
}
