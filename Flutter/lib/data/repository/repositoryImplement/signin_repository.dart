import 'package:btl_flutter/data/model/SigninModel.dart';
import 'package:btl_flutter/data/repository/RepositoryInterface/ISignInRepository.dart';
import 'package:btl_flutter/data/services/servicesImpl/signin_service.dart';
import 'package:btl_flutter/data/services/servicesInterface/ISignInService.dart';

class SignInRepository implements ISignInRepository {
  final ISignInService _signInService;

  SignInRepository({ISignInService? signInService})
      : _signInService = signInService ?? SignInService();

  @override
  Future<Map<String, dynamic>> signIn(SigninModel model) {
    return _signInService.signIn(model);
  }
}
