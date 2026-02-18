import 'dart:io';

import 'package:contact/core/app_assets.dart';
import 'package:contact/core/app_color.dart';
import 'package:contact/core/app_text_theme.dart';
import 'package:contact/core/image_piker.dart';
import 'package:contact/models/contact_model.dart';
import 'package:contact/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

// ignore: must_be_immutable
class CustomShowModalBottomSheet extends StatefulWidget {
  List<ContactModel> contactList = [];
  void Function() onContactAdded;
  CustomShowModalBottomSheet({super.key, required this.onContactAdded});

  final TextEditingController nameControlelr = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final TextEditingController emailControlelr = TextEditingController();
  final TextEditingController phoneControlelr = TextEditingController();

  File? imagePiker;

  @override
  State<CustomShowModalBottomSheet> createState() =>
      _CustomShowModalBottomSheetState();
}

class _CustomShowModalBottomSheetState
    extends State<CustomShowModalBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkBlue,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  width: 143,
                  height: 143,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.gold,
                      width: 1,
                      strokeAlign: 1,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: widget.imagePiker == null
                      ? Center(
                          child: GestureDetector(
                            onTap: () async {
                              var tempImage =
                                  await MyImagePicker.getImageFromGallery();
                              if (tempImage != null) {
                                widget.imagePiker = tempImage;
                              }
                              setState(() {});
                            },
                            child: Lottie.asset(AppAnimations.image_packer),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(
                            widget.imagePiker!,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              SizedBox(width: 21),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: widget.nameControlelr,
                    builder: (context, value, child) {
                      return Text(
                        value.text.isEmpty ? 'User Name' : value.text,
                        style: AppTextTheme.gold16w400,
                      );
                    },
                  ),
                  Divider(color: AppColors.gold),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: widget.emailControlelr,
                    builder: (context, value, child) {
                      return Text(
                        value.text.isEmpty ? 'example@gmail.com' : value.text,
                        style: AppTextTheme.gold16w400,
                      );
                    },
                  ),
                  Divider(color: AppColors.gold),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: widget.phoneControlelr,
                    builder: (context, value, child) {
                      return Text(
                        value.text.isEmpty ? '+20120000000' : value.text,
                        style: AppTextTheme.gold16w400,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 16),

          Form(
            key: widget._globalKey,
            child: Column(
              children: [
                CustomTextFormField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter name please";
                    }
                    final bool nameValid = RegExp('[a-zA-Z]').hasMatch(value);
                    if (!nameValid) {
                      return 'name Not Vailed';
                    }
                    return null;
                  },
                  controlelr: widget.nameControlelr,
                  name: 'Enter Name User',
                ),
                SizedBox(height: 12),
                CustomTextFormField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter email please";
                    }
                    final bool emailValid = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(value);
                    if (!emailValid) {
                      return 'Email Not Vailed';
                    }
                    return null;
                  },
                  controlelr: widget.emailControlelr,
                  name: 'Enter Email User',
                ),

                SizedBox(height: 12),
                CustomTextFormField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter phone please";
                    }
                    final bool phoneValied = RegExp(r'\d').hasMatch(value);
                    if (!phoneValied) {
                      return 'Phone Not Vailed';
                    }
                    return null;
                  },

                  controlelr: widget.phoneControlelr,
                  name: "Enter Phone User",
                ),
                SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),

                    backgroundColor: AppColors.gold,
                    fixedSize: Size(double.infinity, 60),
                  ),

                  onPressed: () {
                    if (widget._globalKey.currentState!.validate()) {
                      widget.contactList.add(
                        ContactModel(
                          email: widget.emailControlelr.text,
                          userName: widget.nameControlelr.text,
                          phone: widget.phoneControlelr.text,
                          image: widget.imagePiker,
                        ),
                      );
                      setState(() {});
                      widget.emailControlelr.text = '';
                      widget.nameControlelr.text = '';
                      widget.phoneControlelr.text = '';

                      setState(() {});
                      Navigator.pop(context);
                    }
                  },
                  child: Center(
                    child: Text(
                      'Enter User',
                      style: AppTextTheme.gold20w500.copyWith(
                        color: AppColors.darkBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
