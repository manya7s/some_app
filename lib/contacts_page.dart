import 'package:flutter/material.dart';
import 'outgoing_call_screen.dart';

class ContactsPage extends StatelessWidget {
  final Function(String, String) onCall;

  const ContactsPage({super.key, required this.onCall});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {"name": "Varun", "number": "111"},
      {"name": "Sohan", "number": "191"},
      {"name": "Sahil", "number": "157"},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Text(
                "Contacts",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),

            // CONTACT LIST
            Expanded(
              child: ListView.separated(
                itemCount: contacts.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Color(0xFF2C2C2E),
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final c = contacts[index];

                  return ListTile(
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF2C2C2E),
                      child: Text(
                        c["name"]![0],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      c["name"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      c["number"]!,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OutgoingCallScreen(
                            phoneNumber: c["number"]!,
                            contactName: c["name"]!,
                          ),
                        ),
                      );

                      if (result == true) {
                        onCall(c["name"]!, c["number"]!);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}