import 'package:btl_flutter/core/constants/app_colors.dart';
import 'package:btl_flutter/ui/profile/components/profile_header.dart';
import 'package:btl_flutter/ui/profile/components/profile_menu_options.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cardColor,
      child: const Column(
        children: [
          ProfileHeader(),
          ProfileMenuOptions(),
        ],
      ),
    );
  }
}
