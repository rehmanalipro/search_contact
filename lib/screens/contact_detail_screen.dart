import 'package:flutter/material.dart';
import '../models/contact.dart';

import '../routes/app_routes.dart';

class ContactDetailScreen extends StatelessWidget {
  final Contact contact;

  const ContactDetailScreen({super.key, required this.contact});

  static final List<Contact> savedContacts = [];

  @override
  Widget build(BuildContext context) {
    // save contact to history
    savedContacts.add(contact);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1E3F),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Contact Details",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.history,
              arguments: savedContacts,
            );
          },

          borderRadius: BorderRadius.circular(16),
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(height: 16),
                Text(
                  contact.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(contact.phone, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                const Text(
                  "Tap to view history",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
