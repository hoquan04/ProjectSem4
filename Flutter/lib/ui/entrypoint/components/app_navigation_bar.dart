
import 'package:btl_flutter/core/constants/app_colors.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:btl_flutter/ui/entrypoint/components/bottom_app_bar_item.dart';
import 'package:flutter/material.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onNavTap,
  });

  final int currentIndex;
  final void Function(int) onNavTap;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: AppDefaults.margin,
      color: AppColors.scaffoldBackground,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // --- Tab 0: Home ---
          Expanded(
            child: BottomAppBarItem(
              name: 'Trang chủ',
              iconLocation: AppIcons.home,
              isActive: currentIndex == 0,
              onTap: () => onNavTap(0),
            ),
          ),

          // --- Tab 1: Menu ---
          Expanded(
            child: BottomAppBarItem(
              name: 'Danh mục',
              iconLocation: AppIcons.menu,
              isActive: currentIndex == 1,
              onTap: () => onNavTap(1),
            ),
          ),

          // --- Khoảng trống ở giữa (cart) ---
          const SizedBox(width: AppDefaults.margin * 4),

          // --- Tab 3: Save ---
          Expanded(
            child: BottomAppBarItem(
              name: 'Thương hiệu',
              iconLocation: AppIcons.save,
              isActive: currentIndex == 3,
              onTap: () => onNavTap(3),
            ),
          ),

          // --- Tab 4: Profile ---
          Expanded(
            child: BottomAppBarItem(
              name: 'Hồ sơ',
              iconLocation: AppIcons.profile,
              isActive: currentIndex == 4,
              onTap: () => onNavTap(4),
            ),
          ),
        ],
      ),

    );
  }
}
