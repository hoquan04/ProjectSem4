import 'package:btl_flutter/data/model/SignUpModel.dart';
import 'package:btl_flutter/data/repository/RepositoryInterface/i_signup_repository.dart';
import 'package:btl_flutter/data/services/servicesImpl/signup_service.dart';
import 'package:btl_flutter/data/services/servicesInterface/ISignUpService.dart';

class SignUpRepository implements ISignUpRepository {
  final ISignUpService _signUpService;

  SignUpRepository({ISignUpService? signUpService})
      : _signUpService = signUpService ?? SignUpService();

  @override
  Future<Map<String, dynamic>> signUp(SignUpModel model) async {
    return await _signUpService.signUp(model);
  }
}