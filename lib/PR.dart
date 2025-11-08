import 'package:flutter/material.dart';
import 'package:taghreed/User.dart';

class ProfileSection extends StatelessWidget {
  final User user;
  const ProfileSection({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 45,
          backgroundColor: Colors.white,
          child: Icon(
            Icons.person,
            size: 60,
            color: Color.fromARGB(255, 102, 154, 196),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          user.name,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          user.jobTitle,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }
}
