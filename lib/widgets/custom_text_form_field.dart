import 'package:contact/core/app_color.dart';
import 'package:contact/core/app_text_theme.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({
    super.key,
    required this.controlelr,
    required this.name,
    required this.validator,
  });

  final TextEditingController controlelr;
  final String name;
  String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      cursorColor: AppColors.gold,
      controller: controlelr,
      validator: validator,

      style: AppTextTheme.gold20w500,
      decoration: InputDecoration(
        hintText: name,
        hintStyle: AppTextTheme.gold16w400,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, strokeAlign: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, strokeAlign: 2),
        ),
      ),
    );
  }
}
