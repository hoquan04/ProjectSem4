import 'dart:io';
import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/app_images.dart';
import 'package:btl_flutter/ui/auth/components/intro_page_background_wrapper.dart';
import 'package:btl_flutter/ui/auth/components/intro_page_body_area.dart';

class IntroLoginPage extends StatefulWidget {
  const IntroLoginPage({super.key});

  @override
  State<IntroLoginPage> createState() => _IntroLoginPageState();
}

class _IntroLoginPageState extends State<IntroLoginPage> {
  DateTime? _lastBackPressed;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();
        if (_lastBackPressed == null || now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
          _lastBackPressed = now;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Nhấn lần nữa để thoát ứng dụng'),
              duration: Duration(seconds: 2),
            ),
          );

          return false; // Không thoát
        }

        return true; // Cho phép thoát
      },
      child: const Scaffold(
        body: Stack(
          children: [
            IntroLoginBackgroundWrapper(imageURL: AppImages.introBackground1),
            IntroPageBodyArea(),
          ],
        ),
      ),
    );
  }
}
