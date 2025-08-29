import 'dart:convert';
import 'package:btl_flutter/data/model/brand.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/data/services/servicesInterface/i_brand_service.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class BrandService implements IBrandService {
  final String _baseUrl = ApiConstants.brandUrl;

  @override
  Future<List<Brand>> getAll() async {
    final uri = Uri.parse('$_baseUrl/all');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      final List<dynamic> jsonList = body['data'];
      return jsonList.map((e) => Brand.fromJson(e)).toList();
    } else {
      throw Exception('Lỗi lấy danh sách thương hiệu');
    }
  }

  @override
  Future<List<Brand>> search(String name) async {
    final uri = Uri.parse('$_baseUrl/search?name=$name');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      final List<dynamic> jsonList = body['data'];
      return jsonList.map((e) => Brand.fromJson(e)).toList();
    } else {
      throw Exception('Lỗi tìm kiếm thương hiệu');
    }
  }

  @override
  Future<Brand?> getById(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Brand?> add(Brand entity) {
    throw UnimplementedError();
  }

  @override
  Future<Brand?> update(int id, Brand entity) {
    throw UnimplementedError();
  }

  @override
  Future<bool> delete(int id) {
    throw UnimplementedError();
  }
}
