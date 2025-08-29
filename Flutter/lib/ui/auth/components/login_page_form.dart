import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/core/utils/validators.dart';
import 'package:btl_flutter/data/model/SigninModel.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/signin_repository.dart';
import 'package:btl_flutter/themes/app_themes.dart';
import 'package:btl_flutter/ui/auth/components/login_button.dart';
import 'package:btl_flutter/ui/auth/forget_password_page.dart';
import 'package:btl_flutter/ui/entrypoint/entrypoint.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginPageForm extends StatefulWidget {
  const LoginPageForm({super.key});

  @override
  State<LoginPageForm> createState() => _LoginPageFormState();
}

class _LoginPageFormState extends State<LoginPageForm> {
  final _key = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool isPasswordShown = false;
  bool _isLoading = false;

  void onPassShowClicked() {
    setState(() {
      isPasswordShown = !isPasswordShown;
    });
  }

  void onLogin() async {
    final isFormOkay = _key.currentState?.validate() ?? false;
    if (!isFormOkay) return;

    setState(() => _isLoading = true);

    final model = SigninModel(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    final repo = SignInRepository();
    final result = await repo.signIn(model);

    setState(() => _isLoading = false);

    if (result['success']) {
      // Token đã được lưu trong SharedPreferences rồi
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const EntryPointUI()),
            (route) => false,
      );

    } else {
      final message = result['message'] ?? 'Đăng nhập thất bại';
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Lỗi đăng nhập"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Đóng"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.defaultTheme.copyWith(
        inputDecorationTheme: AppTheme.secondaryInputDecorationTheme,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDefaults.padding),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Email"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailController,
                validator: Validators.email('Email').call,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: AppDefaults.padding),
              const Text("Mật khẩu"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _passwordController,
                validator: Validators.requiredWithFieldName("Mật khẩu"),
                obscureText: !isPasswordShown,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  suffixIcon: Material(
                    color: Colors.transparent,
                    child: IconButton(
                      onPressed: onPassShowClicked,
                      icon: SvgPicture.asset(AppIcons.eye, width: 24),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ForgetPasswordPage()),
                    );
                  },
                  child: const Text('Bạn quên mật khẩu?'),
                ),
              ),
              const SizedBox(height: 16),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : LoginButton(onPressed: onLogin),
            ],
          ),
        ),
      ),
    );
  }
}
