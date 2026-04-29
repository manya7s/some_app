import 'package:flutter/material.dart';
import 'contacts_page.dart';
import 'recents_page.dart';
import 'dialpad_page.dart';

void main() {
  runApp(const MyApp());
}

class CallLog {
  final String name;
  final String number;
  final DateTime time;
  final bool outgoing;

  CallLog({
    required this.name,
    required this.number,
    required this.time,
    required this.outgoing,
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  List<CallLog> callLogs = [];

  void addCall(String name, String number) {
    setState(() {
      callLogs.insert(
        0,
        CallLog(
          name: name,
          number: number,
          time: DateTime.now(),
          outgoing: true,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: Colors.black,
        body: _selectedIndex == 0
            ? DialPadPage(onCall: addCall)
            : _selectedIndex == 1
            ? RecentsPage(callLogs: callLogs)
            : ContactsPage(onCall: addCall),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.dialpad), label: "Keypad"),
            BottomNavigationBarItem(
                icon: Icon(Icons.access_time), label: "Recents"),
            BottomNavigationBarItem(
                icon: Icon(Icons.contacts), label: "Contacts"),
          ],
        ),
      ),
    );
  }
}