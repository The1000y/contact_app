import 'package:contact/core/app_assets.dart';
import 'package:contact/core/app_color.dart';

import 'package:contact/models/contact_model.dart';
import 'package:contact/widgets/contact_card_widget.dart';
import 'package:contact/widgets/custom_bootom_sheet.dart';
import 'package:contact/widgets/empty_design.dart';
import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contactList = [];

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.darkBlue,

      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 16),
          child: Image.asset(AppImages.logo),
        ),
        leadingWidth: size.width * 0.36,
      ),

      body: contactList.isEmpty
          ? WhenListIsEmpty(size: size)
          : Padding(
              padding: const EdgeInsets.only(left: 16, top: 18, right: 16),
              child: GridView.builder(
                itemCount: contactList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 16,
                  // mainAxisExtent: 150,
                  childAspectRatio: 2 / 2.9,
                  mainAxisSpacing: 16,

                  crossAxisCount: 2,
                ),

                itemBuilder: (context, index) {
                  return ContactCardWidget(
                    deleteContact: () {
                      onDelete(index);
                    },
                    contactModel: ContactModel(
                      email: contactList[index].email,
                      userName: contactList[index].userName,
                      phone: contactList[index].phone,
                      image: contactList[index].image,
                    ),
                  );
                },
              ),
            ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Visibility(
            visible: contactList.isNotEmpty,
            child: FloatingActionButton(
              backgroundColor: AppColors.red,
              child: Icon(Icons.delete, color: AppColors.white),
              onPressed: () {
                contactList.removeLast();
                setState(() {});
              },
            ),
          ),
          SizedBox(height: 16),
          Visibility(
            visible: contactList.length < 6,
            child: FloatingActionButton(
              onPressed: showModalContact,
              backgroundColor: AppColors.gold,
              child: Icon(Icons.add, color: AppColors.darkBlue),
            ),
          ),
        ],
      ),
    );
  }

  void onDelete(int index) {
    contactList.removeAt(index);
    setState(() {});
  }

  void showModalContact() {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: AppColors.darkBlue,
      context: context,
      builder: (context) {
        return CustomShowModalBottomSheet(
          onContactAdded: () {
            setState(() {});
          },
        );
      },
    );
  }
}
