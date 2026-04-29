import 'package:flutter/material.dart';
import 'main.dart';
import 'outgoing_call_screen.dart';

class RecentsPage extends StatelessWidget {
  final List<CallLog> callLogs;

  const RecentsPage({super.key, required this.callLogs});

  String formatTime(DateTime t) {
    return "${t.hour}:${t.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: callLogs.isEmpty
          ? const Center(
          child: Text("No calls",
              style: TextStyle(color: Colors.grey)))
          : ListView.builder(
        itemCount: callLogs.length,
        itemBuilder: (_, i) {
          final log = callLogs[i];

          return ListTile(
            title: Text(log.name,
                style: const TextStyle(color: Colors.white)),
            subtitle: Text(log.number,
                style: const TextStyle(color: Colors.grey)),
            trailing: Text(formatTime(log.time),
                style: const TextStyle(color: Colors.grey)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => OutgoingCallScreen(
                    phoneNumber: log.number,
                    contactName: log.name,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}