import 'package:btl_flutter/data/model/SigninModel.dart';

abstract interface class ISignInRepository {
  Future<Map<String, dynamic>> signIn(SigninModel model);
}
