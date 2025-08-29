import 'package:btl_flutter/data/model/SignUpModel.dart';
import 'package:btl_flutter/data/repository/repositoryImplement/signup_repository.dart';
import 'package:btl_flutter/ui/auth/number_verification_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';

class SignUpButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  const SignUpButton({
    super.key,
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDefaults.padding * 2),
      child: Row(
        children: [
          Text(
            'Đăng ký',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                final signUpModel = SignUpModel(
                  firstName: firstNameController.text.trim(),
                  lastName: lastNameController.text.trim(),
                  email: emailController.text.trim(),
                  password: passwordController.text,
                  confirmPassword: confirmPasswordController.text,
                );

                final result = await SignUpRepository().signUp(signUpModel);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(result['success']
                        ? result['message']
                        : result['message'] ?? 'Đăng ký thất bại'),
                    backgroundColor: result['success'] ? Colors.green : Colors.red,
                  ));

                  if (result['success']) {
                    await Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const NumberVerificationPage()),
                    );
                  }

                }
              }
            },
            style: ElevatedButton.styleFrom(elevation: 1),
            child: SvgPicture.asset(
              AppIcons.arrowForward,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
