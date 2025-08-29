import 'package:btl_flutter/core/constants/app_colors.dart';
import 'package:btl_flutter/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class LoginPageHeader extends StatelessWidget {
  const LoginPageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.3,
          child:  AspectRatio(
            aspectRatio: 1 / 1,
            child: Image.network(AppImages.roundedLogo),
          ),
        ),
        Text(
          'Chào mừng đến với',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          'Q-Shop',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        )
      ],
    );
  }
}
