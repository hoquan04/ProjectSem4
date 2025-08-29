import 'package:btl_flutter/data/enum/CategoryStatus.dart';

class Category {
  int? id;
  String title;
  CategoryStatus status;
  String? image;

  Category({
    this.id,
    required this.title,
    required this.status,
    this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as int?,
      title: json['title'] as String,
      status: CategoryStatusExtension.fromInt(json['status'] as int),
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'status': status.value, // enum -> int
      'image': image,
    };
  }

  @override
  String toString() {
    return 'Category{id: $id, title: $title, status: $status, image: $image}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Category &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}
