import 'package:contact/shared/contact_colors.dart';
import 'package:flutter/material.dart';

class ContactTextfield extends StatelessWidget {
  ContactTextfield({super.key, required this.hint, required this.controller});

  final String hint;
  TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        fillColor: ContactColors.darkBlue,
        filled: true,
        hintText: 'Enter User $hint',
        hintStyle: TextStyle(color: ContactColors.lightBlue, fontSize: 16),
        contentPadding: EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: ContactColors.gold),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: ContactColors.gold),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: Colors.red),
        ),
      ),
      style: TextStyle(color: ContactColors.lightBlue, fontSize: 16),
      cursorColor: ContactColors.gold,
      controller: controller,
    );
  }
}
