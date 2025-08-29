import 'dart:convert';
import 'dart:io';

import 'package:btl_flutter/data/model/SignUpModel.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/data/services/servicesInterface/ISignUpService.dart';
import 'package:http/http.dart' as http;
class SignUpService implements ISignUpService {
  final String _url = '${ApiConstants.baseUrl}/Accounts/SignUp';

  @override
  Future<Map<String, dynamic>> signUp(SignUpModel model) async {
    try {
      final uri = Uri.parse(_url);
      print('🔄 Gửi request POST đến: $_url');

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(model.toJson()),
      );

      print('📥 StatusCode: ${response.statusCode}');
      print('📦 Response: ${response.body}');

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': responseBody['message'] ?? 'Đăng ký thành công',
        };
      } else {
        return {
          'success': false,
          'message': responseBody['message'] ?? 'Đăng ký thất bại',
          'errors': responseBody['errors'] ?? [],
        };
      }
    } on SocketException {
      return {
        'success': false,
        'message': 'Không có kết nối Internet. Vui lòng thử lại.'
      };
    } catch (e) {
      print('❌ Exception: $e');
      return {
        'success': false,
        'message': 'Lỗi không xác định: $e'
      };
    }
  }
}
