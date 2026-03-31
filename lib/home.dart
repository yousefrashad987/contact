import 'package:contact/contact_card.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'package:contact/add_contact.dart';
import 'package:contact/models/contact_model.dart';
import 'package:contact/shared/contact_colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  static const String routeName = 'HOME';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<ContactModel> contacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ContactColors.darkBlue,
      appBar: AppBar(
        title: Image.asset('assets/images/route.png', width: 117, height: 39),
        backgroundColor: ContactColors.darkBlue,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
        child: contacts.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset('assets/images/empty_list.json'),
                  Text(
                    'There is No Contacts Added Here',
                    style: TextStyle(
                      color: ContactColors.gold,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1 / 2,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return ContactCard(
                    contact: contacts[index],
                    onPressed: (contact) {
                      setState(() {
                        contacts.remove(contact);
                      });
                    },
                  );
                },
                itemCount: contacts.length,
              ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 8,
        children: [
          if (contacts.isNotEmpty)
            FloatingActionButton(
              backgroundColor: Colors.red,
              foregroundColor: ContactColors.white,
              onPressed: () {
                setState(() {
                  contacts.removeLast();
                });
              },
              child: Icon(Icons.delete),
            ),
          if (contacts.length < 6)
            FloatingActionButton(
              backgroundColor: ContactColors.gold,
              foregroundColor: ContactColors.darkBlue,
              onPressed: () async {
                final res = await showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                  ),
                  builder: (context) => AddContact(),
                );
                if (res != null) {
                  contacts.add(res);
                }
                setState(() {});
              },
              child: Icon(Icons.add),
            ),
        ],
      ),
    );
  }
}
