import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactHistoryScreen extends StatelessWidget {
  final List<Contact> contacts;

  const ContactHistoryScreen({super.key, required this.contacts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1E3F),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Contact History",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF0A1E3F),
              child: Text(
                "${index + 1}",
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(contact.name),
            subtitle: Text(contact.phone),
          );
        },
      ),
    );
  }
}
