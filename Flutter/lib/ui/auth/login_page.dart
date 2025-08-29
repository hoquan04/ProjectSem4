import 'package:btl_flutter/ui/auth/components/dont_have_account_row.dart';
import 'package:btl_flutter/ui/auth/components/login_header.dart';
import 'package:btl_flutter/ui/auth/components/login_page_form.dart';
import 'package:btl_flutter/ui/auth/components/social_logins.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  const Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LoginPageHeader(),
                LoginPageForm(),
                SizedBox(height: AppDefaults.padding),
                SocialLogins(),
                DontHaveAccountRow(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
