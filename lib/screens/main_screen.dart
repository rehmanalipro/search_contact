import 'package:flutter/material.dart';
import '../models/contact.dart';
import 'contact_list_screen.dart';
import 'contact_history_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  //Global contact history
  final List<Contact> contactHistory = [];

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      // 1 CONTACT LIST TAB
      ContactListScreen(
        onContactOpened: (contact) {
          setState(() {
            contactHistory.add(contact);
          });
        },
      ),

      // 2DETAILS TAB (placeholder – data dependent screen)
      const Center(
        child: Text(
          "Select a contact from Contacts tab",
          style: TextStyle(fontSize: 16, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ),

      //  HISTORY TAB
      ContactHistoryScreen(contacts: contactHistory),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF0A1E3F),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: "Contacts",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Details"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
        ],
      ),
    );
  }
}
