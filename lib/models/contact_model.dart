import 'dart:io';

class ContactModel {
  String userName;
  String email;
  String phone;
  File? image;

  ContactModel({
    required this.email,
    required this.userName,
    required this.phone,
    this.image,
  });
}
