import 'package:btl_flutter/core/constants/app_defaults.dart';
import 'package:btl_flutter/core/constants/app_images.dart';
import 'package:btl_flutter/themes/app_themes.dart';
import 'package:btl_flutter/ui/auth/components/verified_dialogs.dart';
import 'package:btl_flutter/ui/auth/login_page.dart';
import 'package:btl_flutter/ui/auth/number_verification_page.dart';
import 'package:btl_flutter/ui/entrypoint/entrypoint.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NumberVerificationPage extends StatefulWidget {
  const NumberVerificationPage({super.key});

  @override
  State<NumberVerificationPage> createState() => _NumberVerificationPageState();
}

class _NumberVerificationPageState extends State<NumberVerificationPage> {
  final _otp1 = TextEditingController();
  final _otp2 = TextEditingController();
  final _otp3 = TextEditingController();
  final _otp4 = TextEditingController();

  @override
  void dispose() {
    _otp1.dispose();
    _otp2.dispose();
    _otp3.dispose();
    _otp4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppDefaults.padding),
                  margin: const EdgeInsets.all(AppDefaults.margin),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppDefaults.borderRadius,
                  ),
                  child: Column(
                    children: [
                      const NumberVerificationHeader(),
                      OTPTextFields(
                        otp1: _otp1,
                        otp2: _otp2,
                        otp3: _otp3,
                        otp4: _otp4,
                      ),
                      const SizedBox(height: AppDefaults.padding * 3),
                      const ResendButton(),
                      const SizedBox(height: AppDefaults.padding),
                      VerifyButton(
                        otp1: _otp1,
                        otp2: _otp2,
                        otp3: _otp3,
                        otp4: _otp4,
                      ),
                      const SizedBox(height: AppDefaults.padding),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class OTPTextFields extends StatelessWidget {
  final TextEditingController otp1;
  final TextEditingController otp2;
  final TextEditingController otp3;
  final TextEditingController otp4;

  const OTPTextFields({
    super.key,
    required this.otp1,
    required this.otp2,
    required this.otp3,
    required this.otp4,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.defaultTheme.copyWith(
        inputDecorationTheme: AppTheme.otpInputDecorationTheme,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          otpField(context, otp1),
          otpField(context, otp2),
          otpField(context, otp3),
          otpField(context, otp4),
        ],
      ),
    );
  }

  Widget otpField(BuildContext context, TextEditingController controller) {
    return SizedBox(
      width: 68,
      height: 68,
      child: TextFormField(
        controller: controller,
        onChanged: (v) {
          if (v.length == 1) {
            FocusScope.of(context).nextFocus();
          } else if (v.isEmpty) {
            FocusScope.of(context).previousFocus();
          }
        },
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
        keyboardType: TextInputType.number,
      ),
    );
  }
}

class VerifyButton extends StatelessWidget {
  final TextEditingController otp1;
  final TextEditingController otp2;
  final TextEditingController otp3;
  final TextEditingController otp4;

  const VerifyButton({
    super.key,
    required this.otp1,
    required this.otp2,
    required this.otp3,
    required this.otp4,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          final code = otp1.text + otp2.text + otp3.text + otp4.text;

          if (code == '1234') {
            showGeneralDialog(
              context: context,
              barrierDismissible: true,
              barrierLabel: 'dialog',
              pageBuilder: (_, __, ___) => const VerifiedDialog(),
              transitionBuilder: (_, anim, __, child) =>
                  ScaleTransition(scale: anim, child: child),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Mã xác minh không đúng'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: const Text('Xác minh'),
      ),
    );
  }
}


class VerifiedDialog extends StatelessWidget {
  const VerifiedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: AppDefaults.borderRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppDefaults.padding * 3,
          horizontal: AppDefaults.padding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.35,
              child: AspectRatio(
                aspectRatio: 1 / 1,
                child: Image.network(AppImages.verified),
              ),
            ),
            const SizedBox(height: AppDefaults.padding),
            Text(
              'Xác minh thành công!',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppDefaults.padding),
            const Text(
              'Chúc mừng! Bạn đã xác minh tài khoản thành công.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDefaults.padding),
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const EntryPointUI()),
                              (route) => false,
                        );
                      },
                      child: const Text('Đi tới trang chủ'),
                    ),
                  ),
                  const SizedBox(height: AppDefaults.padding),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {

                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      },
                      child: const Text('Đi tới Trang đăng nhập'),
                    ),
                  ),
                ],
              ),

            ),
          ],
        ),
      ),
    );
  }
}
