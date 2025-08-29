import 'order_detail_model.dart';

class OrderModel {
  final int id;
  final String orderCode;
  final String userName;
  final String? firstName;
  final String? lastName;
  final String? email;
  final DateTime createdDate;
  final String? status;
  final List<OrderDetailModel> orderDetails;

  OrderModel({
    required this.id,
    required this.orderCode,
    required this.userName,
    this.firstName,
    this.lastName,
    this.email,
    required this.createdDate,
    this.status,
    required this.orderDetails,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      orderCode: json['orderCode'],
      userName: json['userName'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      createdDate: DateTime.parse(json['createdDate']),
      status: json['status'],
      orderDetails: (json['orderDetails'] as List)
          .map((item) => OrderDetailModel.fromJson(item))
          .toList(),
    );
  }

  /// Gửi lên API, `isUpdate = true` thì thêm `id` vào
  Map<String, dynamic> toJson({bool isUpdate = false}) {
    final map = {
      'orderCode': orderCode,
      'userName': userName,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'createdDate': createdDate.toIso8601String(),
      'status': status,
      'orderDetails': orderDetails.map((e) => e.toJson()).toList(),
    };

    // if (isUpdate && id != 0) {
    //   map['id'] = id;
    // }

    return map;
  }
}
