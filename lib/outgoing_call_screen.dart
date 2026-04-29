import 'package:flutter/material.dart';

class OutgoingCallScreen extends StatefulWidget {
  final String phoneNumber;
  final String contactName;

  const OutgoingCallScreen({
    super.key,
    required this.phoneNumber,
    required this.contactName,
  });

  @override
  State<OutgoingCallScreen> createState() => _OutgoingCallScreenState();
}

class _OutgoingCallScreenState extends State<OutgoingCallScreen> {
  int seconds = 0;
  String time = "0:00";

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;

      setState(() {
        seconds++;
        int min = seconds ~/ 60;
        int sec = seconds % 60;
        time = "$min:${sec.toString().padLeft(2, '0')}";
      });

      _startTimer();
    });
  }

  void _endCall() {
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),

            // CENTERED CONTENT
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.grey.shade800,
                    child: const Icon(Icons.person,
                        size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    widget.contactName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    widget.phoneNumber,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // ACTION ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCircle(Icons.mic_off),
                _buildCircle(Icons.dialpad),
                _buildCircle(Icons.volume_up),
                _buildCircle(Icons.person_add),
              ],
            ),

            const SizedBox(height: 30),

            // END CALL BUTTON
            InkWell(
              onTap: _endCall,
              borderRadius: BorderRadius.circular(50),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF3B30),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.call_end,
                    color: Colors.white, size: 34),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCircle(IconData icon) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}