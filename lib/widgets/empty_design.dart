import 'package:contact/core/app_assets.dart';
import 'package:contact/core/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class WhenListIsEmpty extends StatelessWidget {
  const WhenListIsEmpty({super.key, required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(AppAnimations.empty_list),
        Text('There is No Contacts Added Here', style: AppTextTheme.gold20w500),
        SizedBox(height: size.height * 0.2),
      ],
    );
  }
}
