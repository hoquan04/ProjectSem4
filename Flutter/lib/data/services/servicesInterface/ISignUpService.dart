import 'package:btl_flutter/data/model/SignUpModel.dart';

// ISignUpService.dart
abstract interface class ISignUpService {
  Future<Map<String, dynamic>> signUp(SignUpModel model);
}