import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:image_picker/image_picker.dart';

import 'package:contact/models/contact_model.dart';
import 'package:contact/shared/contact_colors.dart';
import 'package:contact/shared/contact_button.dart';
import 'package:contact/shared/contact_textfield.dart';

class AddContact extends StatefulWidget {
  AddContact({super.key});

  static const String routeName = 'ADD_CONTACT';

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  final ImagePicker picker = ImagePicker();
  File? image;

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();

  String nameText = 'User Name';
  String emailText = 'example@email.com';
  String phoneText = '+200000000000';

  pickImage() async {
    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        image = File(pickedImage.path);
        nameText = name.text;
        emailText = email.text;
        phoneText = phone.text;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: ContactColors.darkBlue,
        padding: EdgeInsets.only(
            left: 16.0,
            top: 16.0,
            right: 16.0,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 5,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: BoxBorder.all(color: ContactColors.gold, width: 2),
                  ),
                  width: 143,
                  height: 146,
                  child: image != null
                      ? Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            image: DecorationImage(
                              image: FileImage(image!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : TextButton(
                          onPressed: pickImage,
                          child: Lottie.asset(
                            'assets/images/image_picker.json',
                          ),
                        ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(nameText, style: TextStyle(color: ContactColors.gold)),
                      Divider(color: ContactColors.gold, thickness: 2),
                      Text(
                        emailText,
                        style: TextStyle(color: ContactColors.gold),
                      ),
                      Divider(color: ContactColors.gold, thickness: 2),
                      Text(
                        phoneText,
                        style: TextStyle(color: ContactColors.gold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ContactTextfield(hint: 'Name', controller: name),
            ContactTextfield(hint: 'Email', controller: email),
            ContactTextfield(hint: 'Phone', controller: phone),
            SizedBox(height: 16),
            ContactButton(
              title: 'Enter user',
              onPressed: () {
                setState(() {
                  ContactModel contact = ContactModel(image: image!.path, name: name.text, email: email.text, phone: phone.text);
                  Navigator.pop(context, contact);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
