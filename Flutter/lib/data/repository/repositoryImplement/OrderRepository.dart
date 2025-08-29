import 'package:btl_flutter/data/model/order_model.dart';
import 'package:btl_flutter/data/services/servicesImpl/OrderService.dart';

class OrderRepository {
  final OrderService _orderService;

  OrderRepository({OrderService? orderService})
      : _orderService = orderService ?? OrderService();

  // Đặt hàng
  Future<OrderModel?> add(OrderModel order) => _orderService.add(order);

  // Lấy tất cả đơn hàng
  Future<List<OrderModel>> getAll() => _orderService.getAll();

  // Lấy đơn hàng theo ID
  Future<OrderModel?> getById(int id) => _orderService.getById(id);

  // Tìm kiếm đơn hàng
  Future<List<OrderModel>> search(String keyword, int pageNow, int pageSize) =>
      _orderService.search(keyword, pageNow, pageSize);

  // Lấy đơn hàng theo trang
  Future<List<OrderModel>> getPage(int pageNow, int pageSize) =>
      _orderService.getPage(pageNow, pageSize);

  // Cập nhật đơn hàng
  Future<OrderModel?> update(int id, OrderModel order) =>
      _orderService.update(id, order);

  // Xóa đơn hàng
  Future<bool> delete(int id) => _orderService.delete(id);
}
