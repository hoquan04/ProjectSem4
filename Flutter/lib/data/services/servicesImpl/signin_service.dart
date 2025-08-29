import 'dart:convert';
import 'dart:io';
import 'package:btl_flutter/data/model/SigninModel.dart';
import 'package:btl_flutter/data/services/api_constants.dart';
import 'package:btl_flutter/data/services/servicesInterface/ISignInService.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SignInService implements ISignInService {
  final String _url = '${ApiConstants.baseUrl}/Accounts/SignIn';

  @override
  Future<Map<String, dynamic>> signIn(SigninModel model) async {
    try {
      final uri = Uri.parse(_url);
      print('🔑 Đăng nhập: POST $_url');

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(model.toJson()),
      );

      print('📥 StatusCode: ${response.statusCode}');
      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200 && responseBody['success'] == true) {
        final token = responseBody['data'];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('jwtToken', token);

        return {
          'success': true,
          'message': responseBody['message'] ?? 'Đăng nhập thành công',
          'token': token,
        };
      } else {
        return {
          'success': false,
          'message': responseBody['message'] ?? 'Đăng nhập thất bại',
        };
      }
    } on SocketException {
      return {
        'success': false,
        'message': 'Không có kết nối mạng. Vui lòng kiểm tra lại.'
      };
    } catch (e) {
      print('❌ Lỗi đăng nhập: $e');
      return {
        'success': false,
        'message': 'Lỗi không xác định: $e',
      };
    }
  }
}
