import 'package:flutter/material.dart';
import 'outgoing_call_screen.dart';

class DialPadPage extends StatefulWidget {
  final Function(String, String) onCall;

  const DialPadPage({super.key, required this.onCall});

  @override
  State<DialPadPage> createState() => _DialPadPageState();
}

class _DialPadPageState extends State<DialPadPage> {
  String number = "";

  void addDigit(String digit) {
    setState(() {
      number += digit;
    });
  }

  void deleteLastDigit() {
    if (number.isEmpty) return;
    setState(() {
      number = number.substring(0, number.length - 1);
    });
  }

  void makeCall() async {
    if (number.isEmpty) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OutgoingCallScreen(
          phoneNumber: number,
          contactName: "Unknown",
        ),
      ),
    );

    if (result == true) {
      widget.onCall("Unknown", number);
    }

    setState(() {
      number = "";
    });
  }

  Widget buildButton(String digit, String letters) {
    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: () => addDigit(digit),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              digit,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
            if (letters.isNotEmpty)
              Text(
                letters,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF8E8E93),
                ),
              )
            else if (digit == "0")
              const Text(
                "+",
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF8E8E93),
                ),
              )
            else
              const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 40),

          // Number display with delete button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (number.isNotEmpty)
                  IconButton(
                    icon: const Icon(
                      Icons.backspace_outlined,
                      color: Color(0xFF8E8E93),
                    ),
                    onPressed: deleteLastDigit,
                  ),
              ],
            ),
          ),

          const Spacer(),

          // Constrained dial pad
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.42,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                crossAxisCount: 3,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  buildButton("1", ""),
                  buildButton("2", "ABC"),
                  buildButton("3", "DEF"),
                  buildButton("4", "GHI"),
                  buildButton("5", "JKL"),
                  buildButton("6", "MNO"),
                  buildButton("7", "PQRS"),
                  buildButton("8", "TUV"),
                  buildButton("9", "WXYZ"),
                  buildButton("*", ""),
                  buildButton("0", ""),
                  buildButton("#", ""),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Call button
          InkWell(
            onTap: makeCall,
            borderRadius: BorderRadius.circular(50),
            child: Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: Color(0xFF34C759),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.call,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }
}