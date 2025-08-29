import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:btl_flutter/core/utils/validators.dart';
import 'package:btl_flutter/ui/auth/components/already_have_accout.dart';
import 'package:btl_flutter/ui/auth/components/sign_up_button.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureText = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.all(AppDefaults.margin),
        padding: const EdgeInsets.all(AppDefaults.padding),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: AppDefaults.boxShadow,
          borderRadius: AppDefaults.borderRadius,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Họ"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _firstNameController,
                validator: Validators.requiredWithFieldName('Họ').call,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: AppDefaults.padding),
              const Text("Tên"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _lastNameController,
                validator: Validators.requiredWithFieldName('Tên').call,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: AppDefaults.padding),
              const Text("Email"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailController,
                textInputAction: TextInputAction.next,
                validator: Validators.email('Email').call,
              ),
              const SizedBox(height: AppDefaults.padding),
              const Text("Mật khẩu"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _passwordController,
                validator: Validators.password.call,
                textInputAction: TextInputAction.next,
                obscureText: _obscureText,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _obscureText = !_obscureText),
                    icon: SvgPicture.asset(
                      AppIcons.eye,
                      width: 24,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppDefaults.padding),
              const Text("Xác nhận mật khẩu"),
              const SizedBox(height: 8),
              TextFormField(
                controller: _confirmPasswordController,
                validator: (value) {
                  if (value != _passwordController.text) {
                    return 'Mật khẩu không khớp';
                  }
                  return null;
                },
                obscureText: _obscureText,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: AppDefaults.padding),
              SignUpButton(
                formKey: _formKey,
                firstNameController: _firstNameController,
                lastNameController: _lastNameController,
                emailController: _emailController,
                passwordController: _passwordController,
                confirmPasswordController: _confirmPasswordController,
              ),
              const AlreadyHaveAnAccount(),
              const SizedBox(height: AppDefaults.padding),
            ],
          ),
        ),
      ),
    );
  }
}
