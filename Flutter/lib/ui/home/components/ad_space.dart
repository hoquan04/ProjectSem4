import 'package:flutter/material.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
class AdSpace extends StatelessWidget {
  const AdSpace({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child:  AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.network(
            'https://i.imgur.com/8hBIsS5.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );;
  }
}
