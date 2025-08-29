import 'package:btl_flutter/data/enum/brand_status.dart';

class Brand {
  int? id;
  String name;
  String description;
  String? image;
  BrandStatus status;

  Brand({
    this.id,
    required this.name,
    required this.description,
    this.image,
    required this.status,
  });

  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      id: json['id'] as int?,
      name: json['name'] as String,
      description: json['description'] as String,
      image: json['image'] as String?,
      status: BrandStatusExtension.fromInt(json['status'] as int),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'status': status.value, // enum -> int
    };
  }

  @override
  String toString() {
    return 'Brand{id: $id, name: $name, description: $description, status: $status, image: $image}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Brand &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}
