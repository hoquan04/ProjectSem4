import 'package:btl_flutter/data/model/SigninModel.dart';

abstract interface class ISignInService {
  Future<Map<String, dynamic>> signIn(SigninModel model);
}
