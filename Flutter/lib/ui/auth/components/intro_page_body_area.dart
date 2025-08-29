
import 'package:btl_flutter/ui/auth/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/core/constants/app_colors.dart';

class IntroPageBodyArea extends StatelessWidget {
  const IntroPageBodyArea({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Column(

          children: [
            const Spacer(flex: 1),
            Padding(
                padding:const EdgeInsets.all(AppDefaults.padding),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chào mừng đến với',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                      RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.headlineMedium, // Style mặc định
                          children: [
                            TextSpan(
                              text: 'Q-Shop',
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            TextSpan(
                              text: ' của chúng tôi',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),
            ),
            const Spacer(flex: 5),
            Padding(
              padding: const EdgeInsets.all(AppDefaults.padding),
              child: Column(

                children: [
                  SizedBox(
                    width: double.infinity,
                      child: ElevatedButton(
                        onPressed: (){},
                            // Navigator.push(
                            //   context,
                              // MaterialPageRoute(builder: (_) => const CategoryProductPage()),
                            // ),
                        child: const Text('Đăng nhập bằng số điện thoại hoặc email'),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                  ),
                  const SizedBox(height: AppDefaults.padding),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () =>
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const SignUpPage()),
                          ),

                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.black,
                        backgroundColor: Colors.white,
                      ),
                      child: const Text('Tạo một tài khoản'),
                    ),
                  )
                ],
              ),
            )
          ],
        )
    );
  }
}
