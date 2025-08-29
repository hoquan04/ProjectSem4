class Bundle {
  String name;
  String cover;
  List<String> itemNames;
  double price;
  double mainPrice;

  Bundle({
    required this.name,
    required this.cover,
    required this.itemNames,
    required this.price,
    required this.mainPrice,
  });

  factory Bundle.fromJson(Map<String, dynamic> json) {
    return Bundle(
      name: json['name'] as String,
      cover: json['cover'] as String,
      itemNames: List<String>.from(json['itemNames']),
      price: (json['price'] as num).toDouble(),
      mainPrice: (json['mainPrice'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'cover': cover,
      'itemNames': itemNames,
      'price': price,
      'mainPrice': mainPrice,
    };
  }

  @override
  String toString() {
    return 'Bundle{name: $name, price: $price, mainPrice: $mainPrice}';
  }
}
