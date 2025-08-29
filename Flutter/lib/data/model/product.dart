class Product {
  int? id;
  String name;
  double weight;
  String? description;
  double price;
  double salePrice;
  int? brandId;
  int? categoryId;
  String? brandName;
  String? categoryTitle;
  String? image;
  int star;

  Product({
    this.id,
    required this.name,
    required this.weight,
    this.description,
    required this.price,
    required this.salePrice,
    this.brandId,
    this.categoryId,
    this.brandName,
    this.categoryTitle,
    this.image,
    this.star = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int?,
      name: json['name'] ?? '',
      weight: (json['weight'] as num?)?.toDouble() ?? 0,
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      salePrice: (json['salePrice'] ?? json['saleprice'] as num?)?.toDouble() ?? 0,
      brandId: json['brandId'] as int?,
      categoryId: json['categoryId'] as int?,
      brandName: json['brandName'] as String?,
      categoryTitle: json['categoryTitle'] as String?,
      image: json['image'] as String?,
      star: json['star'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'weight': weight,
      'description': description,
      'price': price,
      'salePrice': salePrice,
      'brandId': brandId,
      'categoryId': categoryId,
      'brandName': brandName,
      'categoryTitle': categoryTitle,
      'image': image,
      'star': star,
    };
  }

  @override
  String toString() {
    return 'Product{id: $id, name: $name, brand: $brandName, category: $categoryTitle, price: $price}';
  }
}
