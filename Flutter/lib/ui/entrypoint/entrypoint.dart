import 'package:btl_flutter/core/constants/app_colors.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:btl_flutter/ui/cart/cart_page.dart';
import 'package:btl_flutter/ui/home/home_page.dart';
import 'package:btl_flutter/ui/menu/menu_page.dart';
import 'package:btl_flutter/ui/profile/profile_page.dart';
import 'package:btl_flutter/ui/save/brand_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EntryPointUI extends StatefulWidget {
  const EntryPointUI({super.key});

  @override
  State<EntryPointUI> createState() => EntryPointUIState();
}

class EntryPointUIState extends State<EntryPointUI> {
  DateTime? _lastBackPressed;
  int _currentTabIndex = 0;

  final List<String> _tabTitles = [
    'Trang chủ',
    'Danh mục',
    'Thương hiệu',
    'Hồ sơ',
  ];

  void _openCartPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CartPage(),
      ),
    ).then((_) {
      // Khi quay lại từ trang Cart, làm mới trạng thái
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _handleWillPop,
      child: DefaultTabController(
        length: 4,
        initialIndex: _currentTabIndex,
        child: Scaffold(
          body: TabBarView(
            children: [
              const HomePage(),
              const MenuPage(),
              const BrandPage(),
              const ProfilePage(),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Material(
              color: AppColors.scaffoldBackground,
              child: TabBar(
                onTap: (index) {
                  setState(() {
                    _currentTabIndex = index;
                  });
                },
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.placeholder,
                indicatorColor: AppColors.primary,
                tabs: [
                  Tab(
                    icon: SvgPicture.asset(
                      AppIcons.home,
                      colorFilter: ColorFilter.mode(
                        _currentTabIndex == 0 ? AppColors.primary : AppColors.placeholder,
                        BlendMode.srcIn,
                      ),
                    ),
                    text: 'Trang chủ',
                  ),
                  Tab(
                    icon: SvgPicture.asset(
                      AppIcons.menu,
                      colorFilter: ColorFilter.mode(
                        _currentTabIndex == 1 ? AppColors.primary : AppColors.placeholder,
                        BlendMode.srcIn,
                      ),
                    ),
                    text: 'Danh mục',
                  ),
                  Tab(
                    icon: SvgPicture.asset(
                      AppIcons.save,
                      colorFilter: ColorFilter.mode(
                        _currentTabIndex == 2 ? AppColors.primary : AppColors.placeholder,
                        BlendMode.srcIn,
                      ),
                    ),
                    text: 'Thương hiệu',
                  ),
                  Tab(
                    icon: SvgPicture.asset(
                      AppIcons.profile,
                      colorFilter: ColorFilter.mode(
                        _currentTabIndex == 3 ? AppColors.primary : AppColors.placeholder,
                        BlendMode.srcIn,
                      ),
                    ),
                    text: 'Hồ sơ',
                  ),
                ],
              ),
            ),
          ),
          floatingActionButton: _currentTabIndex == 0
              ? FloatingActionButton(
            onPressed: () => _openCartPage(context),
            backgroundColor: AppColors.primary,
            child: SvgPicture.asset(AppIcons.cart),
          )
              : null,
        ),
      ),
    );
  }

  Future<bool> _handleWillPop() async {
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;

      // Tính toán vị trí hiển thị
      final bottomPadding = MediaQuery.of(context).padding.bottom;
      const bottomNavBarHeight = kBottomNavigationBarHeight;
      final totalBottomSpace = bottomNavBarHeight + bottomPadding;

      // Hiển thị overlay
      final overlay = Overlay.of(context);
      final overlayEntry = OverlayEntry(
        builder: (context) => Positioned(
          bottom: totalBottomSpace + 16, // Cách bottomNavigationBar 16px
          left: 20,
          right: 20,
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(10),
            color: AppColors.primary.withOpacity(0.9), // Màu có độ trong suốt
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: const Text('Nhấn lần nữa để thoát ứng dụng',
                  style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      );

      overlay.insert(overlayEntry);

      // Tự động ẩn sau 2 giây
      Future.delayed(const Duration(seconds: 2), () {
        overlayEntry.remove();
      });

      return false;
    }
    return true;
  }
}