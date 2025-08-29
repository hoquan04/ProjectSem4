import 'package:btl_flutter/core/components/app_back_button.dart';
import 'package:btl_flutter/core/components/app_settings_tile.dart';
import 'package:btl_flutter/core/constants/constants.dart';
import 'package:btl_flutter/ui/auth/intro_login_page.dart';
import 'package:btl_flutter/ui/auth/login_page.dart';
import 'package:btl_flutter/ui/auth/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DrawerPage extends StatefulWidget {
  const DrawerPage({super.key});

  @override
  State<DrawerPage> createState() => _DrawerPageState();
}

class _DrawerPageState extends State<DrawerPage> {
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkToken();
  }

  Future<void> _checkToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwtToken');
    setState(() {
      _isLoggedIn = token != null && token.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Menu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDefaults.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSettingsListTile(
              label: 'Bạn bè',
              trailing: SvgPicture.asset(AppIcons.right),
            ),
            AppSettingsListTile(
              label: 'Về chúng tôi',
              trailing: SvgPicture.asset(AppIcons.right),
            ),
            AppSettingsListTile(
              label: 'Câu hỏi',
              trailing: SvgPicture.asset(AppIcons.right),
            ),
            AppSettingsListTile(
              label: 'Đội nhóm',
              trailing: SvgPicture.asset(AppIcons.right),
            ),
            AppSettingsListTile(
              label: 'Trung tâm hỗ trợ',
              trailing: SvgPicture.asset(AppIcons.right),
            ),
            AppSettingsListTile(
              label: 'Liên hệ',
              trailing: SvgPicture.asset(AppIcons.right),
            ),
            const SizedBox(height: AppDefaults.padding * 3),

            _isLoggedIn
                ? AppSettingsListTile(
              label: 'Đăng xuất',
              trailing: SvgPicture.asset(AppIcons.right),
              onTap: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('jwtToken');

                // Quay về IntroLoginPage
                if (!mounted) return;
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (_) => const IntroLoginPage()),
                      (route) => false,
                );
              },
            )
                : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSettingsListTile(
                  label: 'Đăng nhập',
                  trailing: SvgPicture.asset(AppIcons.right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LoginPage()),
                    );
                  },
                ),
                AppSettingsListTile(
                  label: 'Đăng ký',
                  trailing: SvgPicture.asset(AppIcons.right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const SignUpPage()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
