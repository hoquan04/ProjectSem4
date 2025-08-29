import 'package:btl_flutter/ui/auth/intro_login_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/constants.dart';
import 'profile_list_tile.dart';

class ProfileMenuOptions extends StatelessWidget {
  const ProfileMenuOptions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppDefaults.padding),
      padding: const EdgeInsets.all(AppDefaults.padding),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: AppDefaults.boxShadow,
        borderRadius: AppDefaults.borderRadius,
      ),
      child: Column(
        children: [
          ProfileListTile(
            title: 'Hồ sơ của ti',
            icon: AppIcons.profilePerson,
            onTap: () {}
                // Navigator.pushNamed(context, AppRoutes.profileEdit),
          ),
          const Divider(thickness: 0.1),
          ProfileListTile(
            title: 'Thông báo',
            icon: AppIcons.profileNotification,
            // onTap: () => Navigator.pushNamed(context, AppRoutes.notifications),
              onTap: () {}
          ),
          const Divider(thickness: 0.1),
          ProfileListTile(
            title: 'Cài đặt',
            icon: AppIcons.profileSetting,
            // onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
              onTap: () {}
          ),
          const Divider(thickness: 0.1),
          ProfileListTile(
            title: 'Thanh Toán',
            icon: AppIcons.profilePayment,
            // onTap: () => Navigator.pushNamed(context, AppRoutes.paymentMethod),
              onTap: () {}
          ),
          const Divider(thickness: 0.1),
          ProfileListTile(
            title: 'Đăng xuất',
            icon: AppIcons.profileLogout,
            // onTap: () => Navigator.pushNamed(context, AppRoutes.loginOrSignup), onTap: () {}
              onTap: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('jwtToken'); // ✅ Xóa token

                // Chuyển hướng về màn hình login
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const IntroLoginPage()),
                      (route) => false,
                );
              }

          ),
        ],
      ),
    );
  }
}
