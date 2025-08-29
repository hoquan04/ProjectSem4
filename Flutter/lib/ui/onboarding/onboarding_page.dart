import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/ui/auth/intro_login_page.dart';
import 'package:btl_flutter/ui/entrypoint/entrypoint.dart';
import 'package:btl_flutter/ui/onboarding/components/onboarding_view.dart';
import 'package:btl_flutter/ui/onboarding/dummy/onboarding_data.dart';
import 'package:btl_flutter/ui/onboarding/dummy/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/app_colors.dart';
import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}
//nội dung
class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;
  late PageController controller;
  List<OnboardingModel> items = OnboardingData.items;

  // onPageChange(int value) {
  //   currentPage = value;
  //   setState(() {});
  //
  //
  // }

  onPageChange(int value) {
    currentPage = value;
    setState(() {});

    if (value == items.length) {
      // Vuốt qua trang phụ → điều hướng luôn
      _gotoLoginSignUp();
    }
  }

  _gotoNextPage() {
    if (currentPage < items.length - 1) {
      controller.nextPage(
        duration: AppDefaults.duration,
        curve: Curves.ease,
      );
    } else {
      _gotoLoginSignUp();
    }
  }

  _gotoLoginSignUp() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const IntroLoginPage()),
    );

  }

  @override
  void initState() {
    super.initState();
    controller = PageController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Column(
                children: [
                  const Spacer(),
                  // Expanded(
                  //     flex: 8,
                  //     child: PageView.builder(
                  //         onPageChanged: onPageChange,
                  //         itemCount: items.length,
                  //         controller: controller,
                  //         itemBuilder: (context, index){
                  //           return OnboardingView(
                  //             data: items[index],
                  //           );
                  //         }
                  //     )
                  // ),
                  Expanded(
                    flex: 8,
                    child: PageView.builder(
                      onPageChanged: onPageChange,
                      itemCount: items.length + 1,
                      controller: controller,
                      itemBuilder: (context, index){
                        if (index == items.length) {

                          return const SizedBox(); // Hoặc Placeholder()
                        }
                        return OnboardingView(data: items[index]);
                      }
                    )
                  ),
                  const Spacer(),
                  Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      TweenAnimationBuilder(
                        duration: AppDefaults.duration,
                        tween: Tween<double>(
                            begin: 0, end: (1 / items.length) * (currentPage + 1)),
                        curve: Curves.easeInOutBack,
                        builder: (context, double value, _) => SizedBox(
                          height: 70,
                          width: 70,
                          child: CircularProgressIndicator(
                            value: value,
                            strokeWidth: 6,
                            backgroundColor: AppColors.cardColor,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _gotoNextPage,
                        style: ElevatedButton.styleFrom(shape: const CircleBorder(),backgroundColor: AppColors.primary,),
                        child: SvgPicture.asset(
                          AppIcons.arrowForward,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),

                ],
            )
        ),

    );
  }
}

