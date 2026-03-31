import 'dart:io';

import 'package:flutter/material.dart';

import 'package:contact/models/contact_model.dart';
import 'package:contact/shared/contact_colors.dart';
import 'package:lottie/lottie.dart';

class ContactCard extends StatelessWidget {
  ContactCard({super.key, required this.contact, required this.onPressed});

  ContactModel contact;
  Function(ContactModel) onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  child: buildContactImage(),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: ContactColors.gold,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: EdgeInsets.all(8),
                  child: Text(
                    contact.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ContactColors.darkBlue,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: ContactColors.gold,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.mail, color: ContactColors.darkBlue, size: 25),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          contact.email,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: ContactColors.darkBlue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.phone_in_talk,
                        color: ContactColors.darkBlue,
                        size: 25,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          contact.phone,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: ContactColors.darkBlue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: ContactColors.white,
                      minimumSize: Size(double.infinity, 0),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      textStyle: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () => onPressed(contact),
                    label: Text('Delete'),
                    icon: Icon(Icons.delete, color: ContactColors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildContactImage() {
    if (contact.image != null && contact.image.isNotEmpty) {
      if (contact.image.startsWith('assets/')) {
        return Image.asset(
          contact.image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        );
      } else {
        return Image.file(
          File(contact.image),
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        );
      }
    } else {
      return Lottie.asset('assets/animations/image_picker.json');
    }
  }
}
