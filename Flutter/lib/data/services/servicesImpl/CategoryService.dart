  // category_service.dart
  import 'dart:convert';
  import 'package:btl_flutter/data/services/servicesInterface/ICategoryService.dart';
  import 'package:http/http.dart' as http;
  import 'package:btl_flutter/data/model/category.dart';
  import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';


  class CategoryService implements ICategoryService {
    final String _baseUrl = ApiConstants.categoryUrl;

    @override
    Future<List<Category>> getAll() async {
      final uri = Uri.parse('$_baseUrl/all');
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('jwtToken');

      try {
        final response = await http.get(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );

        if (response.statusCode == 200) {
          final bodyContent = utf8.decode(response.bodyBytes);
          final Map<String, dynamic> body = jsonDecode(bodyContent);
          final List<dynamic> jsonList = body['data'];
          return jsonList.map((json) => Category.fromJson(json)).toList();
        } else {
          throw Exception('Lấy danh sách danh mục thất bại. Mã lỗi: ${response.statusCode}');
        }
      } catch (e) {
        throw Exception('Lỗi lấy danh sách danh mục: $e');
      }
    }

    @override
    Future<Category?> getById(int id) async {
      throw UnimplementedError();
    }

    @override
    Future<Category?> add(Category entity) async {
      throw UnimplementedError();
    }

    @override
    Future<Category?> update(int id, Category entity) async {
      throw UnimplementedError();
    }

    @override
    Future<bool> delete(int id) async {
      throw UnimplementedError();
    }
  }
