

import 'package:btl_flutter/ui/profile/components/profile_squre_tile.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/constants.dart';
class ProfileHeaderOptions extends StatelessWidget {
  const ProfileHeaderOptions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppDefaults.padding),
      padding: const EdgeInsets.all(AppDefaults.padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppDefaults.borderRadius,
        boxShadow: AppDefaults.boxShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ProfileSqureTile(
            label: 'Tất cả đơn hang',
            icon: AppIcons.truckIcon,
            onTap: () {
              // Navigator.pushNamed(context, AppRoutes.myOrder);
            },
          ),

          ProfileSqureTile(
            label: 'Địa chỉ',
            icon: AppIcons.homeProfile,
            onTap: () {
              // Navigator.pushNamed(context, AppRoutes.deliveryAddress);
            },
          ),
        ],
      ),
    );
  }
}
