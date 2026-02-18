import 'package:contact/core/app_assets.dart';
import 'package:contact/core/app_color.dart';
import 'package:contact/core/app_text_theme.dart';
import 'package:contact/models/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

// ignore: must_be_immutable
class ContactCardWidget extends StatelessWidget {
  ContactCardWidget({
    super.key,
    required this.contactModel,
    required this.deleteContact,
  });
  ContactModel contactModel;

  VoidCallback deleteContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              contactModel.image == null
                  ? Lottie.asset(AppAnimations.empty_image2)
                  : ClipRRect(
                      borderRadius: BorderRadiusGeometry.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: Image.file(
                        contactModel.image!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
              Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: Text(
                  contactModel.userName,
                  style: AppTextTheme.gold16w400.copyWith(
                    color: AppColors.darkBlue,
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(flex: 1, child: Image.asset(AppIcons.email)),

              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: Text(contactModel.email),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(flex: 1, child: Image.asset(AppIcons.phone)),

              Expanded(flex: 4, child: Text(contactModel.phone)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
              ),
              onPressed: deleteContact,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.delete, size: 25, color: AppColors.gold),
                    SizedBox(width: 6),
                    Text('Delete', style: AppTextTheme.gold16w400),
                    SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
