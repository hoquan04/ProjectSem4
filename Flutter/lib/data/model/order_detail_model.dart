class OrderDetailModel {
  final int productId;
  final int quantity;
  final double price; // Đổi từ unitPrice → price
  final String userName;
  final String orderCode;

  // Các trường này chỉ để hiển thị UI (không gửi lên server)
  final String? productName;
  final String? imageUrl;

  OrderDetailModel({
    required this.productId,
    required this.quantity,
    required this.price,
    required this.userName,
    required this.orderCode,
    this.productName,
    this.imageUrl,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      productId: json['productId'] ?? 0,
      quantity: json['quantity'] ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      userName: json['userName'] ?? '',
      orderCode: json['orderCode'] ?? '',
      productName: json['productName'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'quantity': quantity,
      'price': price,
      'userName': userName,
      'orderCode': orderCode,
      // Không cần gửi productName, imageUrl lên server
    };
  }
}
