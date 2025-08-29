
import 'package:btl_flutter/ui/auth/login_page.dart';
import 'package:flutter/material.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Đã có tài khoản đi tới đăng nhập ?'),
        TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
          ),
          child: const Text('Đăng nhập'),
          style: TextButton.styleFrom(
            // foregroundColor: AppColors.primary
          ),
        ),
      ],
    );;
  }
}
