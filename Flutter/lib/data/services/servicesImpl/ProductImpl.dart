import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/data/services/servicesInterface/productInterface.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductService implements IProductService {
  final String _baseUrl = ApiConstants.productUrl;


  @override
  Future<List<Product>> getAll() async {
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
        return jsonList.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }



  @override
  Future<Product?> getById(int id) async {
    final uri = Uri.parse('$_baseUrl/$id');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final bodyContent = utf8.decode(response.bodyBytes);
        final Map<String, dynamic> body = jsonDecode(bodyContent);

        // ✅ Lấy đúng dữ liệu trong key 'data'
        final productJson = body['data'];
        return Product.fromJson(productJson);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Failed to load product. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load product: $e');
    }
  }

  @override
  Future<Product?> add(Product product, {List<int>? imageBytes, String? imageName}) async {
    final uri = Uri.parse('$_baseUrl/add');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      if (imageBytes != null && imageName != null) {
        // Handle with image upload
        var request = http.MultipartRequest('POST', uri);

        // Add image file
        final mimeType = lookupMimeType(imageName) ?? 'application/octet-stream';
        request.files.add(http.MultipartFile.fromBytes(
          'imageFile',
          imageBytes,
          filename: path.basename(imageName),
          contentType: MediaType.parse(mimeType),
        ));

        // Add product data as JSON
        request.fields['product'] = jsonEncode(product.toJson());

        final response = await request.send();
        final responseString = await response.stream.bytesToString();

        if (response.statusCode == 201) {
          return Product.fromJson(jsonDecode(responseString));
        } else {
          throw Exception('Failed to add product. Status code: ${response.statusCode}');
        }
      } else {
        // Handle without image
        final response = await http.post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(product.toJson()),
        );

        if (response.statusCode == 201) {
          return Product.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
        } else {
          throw Exception('Failed to add product. Status code: ${response.statusCode}');
        }
      }
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  @override
  Future<Product?> update(int id, Product product, {List<int>? imageBytes, String? imageName}) async {
    final uri = Uri.parse('$_baseUrl/update/$id');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      if (imageBytes != null && imageName != null) {
        // Handle with image upload
        var request = http.MultipartRequest('PUT', uri);

        // Add image file
        final mimeType = lookupMimeType(imageName) ?? 'application/octet-stream';
        request.files.add(http.MultipartFile.fromBytes(
          'imageFile',
          imageBytes,
          filename: path.basename(imageName),
          contentType: MediaType.parse(mimeType),
        ));

        // Add product data as JSON
        request.fields['product'] = jsonEncode(product.toJson());

        final response = await request.send();
        final responseString = await response.stream.bytesToString();

        if (response.statusCode == 200) {
          return Product.fromJson(jsonDecode(responseString));
        } else if (response.statusCode == 404) {
          return null;
        } else {
          throw Exception('Failed to update product. Status code: ${response.statusCode}');
        }
      } else {
        // Handle without image
        final response = await http.put(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(product.toJson()),
        );

        if (response.statusCode == 200) {
          return Product.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
        } else if (response.statusCode == 404) {
          return null;
        } else {
          throw Exception('Failed to update product. Status code: ${response.statusCode}');
        }
      }
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  @override
  Future<bool> delete(int id) async {
    final uri = Uri.parse('$_baseUrl/$id');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      final response = await http.delete(uri);
      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 404) {
        return false;
      } else {
        throw Exception('Failed to delete product. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }



  @override
  Future<List<Product>> search(String keyword) async {
    final uri = Uri.parse('${ApiConstants.productUrl}/search?keyword=$keyword');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final body = jsonDecode(utf8.decode(response.bodyBytes));
        final List<dynamic> jsonList = body['data']['data'];
        return jsonList.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception('Failed to search products');
      }
    } catch (e) {
      throw Exception('Search error: $e');
    }
  }

  @override
  Future<List<Product>> getByCategoryId(int categoryId) async {
    final uri = Uri.parse('${ApiConstants.productUrl}/by-category/$categoryId');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final body = jsonDecode(utf8.decode(response.bodyBytes));
        final List<dynamic> jsonList = body['data'];
        return jsonList.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load products by category ID');
      }
    } catch (e) {
      throw Exception('Error getByCategoryId: $e');
    }
  }

  @override
  Future<List<Product>> getByBrandId(int brandId) async {
    final uri = Uri.parse('${ApiConstants.productUrl}/by-brand/$brandId');
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token', // gửi token ở đây
      },
    );

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final body = jsonDecode(utf8.decode(response.bodyBytes));
        final List<dynamic> jsonList = body['data'];
        return jsonList.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load products by brand ID');
      }
    } catch (e) {
      throw Exception('Error getByBrandId: $e');
    }
  }

}