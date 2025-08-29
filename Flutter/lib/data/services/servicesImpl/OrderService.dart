import 'dart:convert';
import 'package:btl_flutter/data/model/order_model.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class OrderService {
  final String _baseUrl = ApiConstants.orderUrl;

  Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken') ?? '';
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // Đặt hàng
  Future<OrderModel?> add(OrderModel entity) async {
    final uri = Uri.parse(_baseUrl);
    final headers = await _getHeaders();
    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode(entity.toJson()),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      return OrderModel.fromJson(body['data']);
    } else {
      throw Exception("Đặt hàng thất bại: ${response.body}");
    }
  }

  // Lấy danh sách tất cả đơn hàng
  Future<List<OrderModel>> getAll() async {
    final uri = Uri.parse(_baseUrl);
    final headers = await _getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      final List<dynamic> dataList = body['data'];
      return dataList.map((e) => OrderModel.fromJson(e)).toList();
    } else {
      throw Exception("Lỗi khi lấy đơn hàng: ${response.body}");
    }
  }

  // Lấy đơn hàng theo ID
  Future<OrderModel?> getById(int id) async {
    final uri = Uri.parse("$_baseUrl/$id");
    final headers = await _getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      return OrderModel.fromJson(body['data']);
    } else {
      return null;
    }
  }

  // Tìm kiếm đơn hàng theo keyword
  Future<List<OrderModel>> search(String keyword, int pageNow, int pageSize) async {
    final uri = Uri.parse(
        "$_baseUrl/search?keyword=$keyword&pageNow=$pageNow&pageSize=$pageSize");
    final headers = await _getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      final List<dynamic> resultList = body['data']['data'];
      return resultList.map((e) => OrderModel.fromJson(e)).toList();
    } else {
      throw Exception("Tìm kiếm đơn hàng thất bại: ${response.body}");
    }
  }

  // Lấy đơn hàng theo trang
  Future<List<OrderModel>> getPage(int pageNow, int pageSize) async {
    final uri = Uri.parse("$_baseUrl/page?pageNow=$pageNow&pageSize=$pageSize");
    final headers = await _getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      final List<dynamic> resultList = body['data']['data'];
      return resultList.map((e) => OrderModel.fromJson(e)).toList();
    } else {
      throw Exception("Lấy đơn hàng theo trang thất bại: ${response.body}");
    }
  }

  // Xoá đơn hàng
  Future<bool> delete(int id) async {
    final uri = Uri.parse("$_baseUrl/$id");
    final headers = await _getHeaders();
    final response = await http.delete(uri, headers: headers);
    return response.statusCode == 200;
  }

  // Cập nhật trạng thái đơn hàng
  Future<OrderModel?> update(int id, OrderModel entity) async {
    final uri = Uri.parse("$_baseUrl/$id");
    final headers = await _getHeaders();
    final response = await http.put(
      uri,
      headers: headers,
      body: jsonEncode(entity.toJson()),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      return OrderModel.fromJson(body['data']);
    } else {
      throw Exception("Cập nhật đơn hàng thất bại: ${response.body}");
    }
  }
}
