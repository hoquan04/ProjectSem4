import 'package:btl_flutter/themes/app_themes.dart';
import 'package:btl_flutter/ui/entrypoint/entrypoint.dart';
import 'package:btl_flutter/ui/onboarding/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('jwtToken');

  runApp(MyApp(isLoggedIn: token != null));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.defaultTheme,
      home: isLoggedIn ? const EntryPointUI() : const OnboardingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
