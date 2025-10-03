class BrandModel {
  int? id;
  String? name;
  String? description;
  String? logoUrl;
  String? website;
  int? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  BrandModel({
    this.id,
    this.name,
    this.description,
    this.logoUrl,
    this.website,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) => BrandModel(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    logoUrl: json["logo_url"],
    website: json["website"],
    isActive: json["is_active"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJsonForCreate() => {
    "name": name,
    "description": description,
    "website": website,
    "is_active": isActive == 1 ? true : false,
  };

  Map<String, dynamic> toJson() => {
    //"id": id,
    "name": name,
    "description": description,
    //"logo_url": logoUrl,
    "website": website,
    "is_active": isActive == 1 ? true : false,
  };
}
