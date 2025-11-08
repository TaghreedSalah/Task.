import 'package:flutter/material.dart';

class CVHeader extends StatelessWidget {
  const CVHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "السيرة الذاتية",
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }
}
