// Suggested code may be subject to a license. Learn more: ~LicenseLog:2163834907.
import 'package:flutter/material.dart';

class Display extends StatelessWidget {
  final String value;

  const Display({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 500,
      height: 100,
      child: Container(
        color: Colors.black,
        padding: const EdgeInsets.all(16.0),
        alignment: Alignment.bottomRight,
        child: Text(
          value,
          style: const TextStyle(
            fontFamily: "Doto",
            fontSize: 48.0,
            fontWeight: FontWeight.bold,
            color: Colors.lightGreenAccent,
          ),
        ),
      ),
    );
  }
}
