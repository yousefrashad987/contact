import 'package:contact/shared/contact_colors.dart';
import 'package:flutter/material.dart';

class ContactButton extends StatelessWidget {
  const ContactButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  final String title;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: ContactColors.gold,
        foregroundColor: ContactColors.darkBlue,
        overlayColor: Colors.transparent,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
      ),
      onPressed: onPressed,
      child: Text(title),
    );
  }
}
