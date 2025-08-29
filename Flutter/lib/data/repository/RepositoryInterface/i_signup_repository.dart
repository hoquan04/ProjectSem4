import 'package:btl_flutter/data/model/SignUpModel.dart';

// ISignUpRepository.dart
abstract interface class ISignUpRepository {
  Future<Map<String, dynamic>> signUp(SignUpModel model);
}