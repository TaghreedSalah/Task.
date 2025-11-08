import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:taghreed/CV.dart';
import 'package:taghreed/IN.dart' show InfoRow;
import 'package:taghreed/IP.dart';
import 'package:taghreed/IU.dart';
import 'package:taghreed/PR.dart';
import 'package:taghreed/SE.dart' show Section;
import 'package:taghreed/User.dart';

class CVScreen extends StatelessWidget {
  final IUserService userService;
  final IPdfService pdfService;

  const CVScreen({
    super.key,
    required this.userService,
    required this.pdfService,
  });

  Future<void> _exportToPdf(BuildContext context, User user) async {
    final file = await pdfService.generateUserCV(user);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("تم إنشاء ملف PDF: ${file.path}")));
  }

  @override
  Widget build(BuildContext context) {
    final user = userService.getUserData();

    return Scaffold(
      backgroundColor: const Color(0xffe8f1f8),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 360,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color.fromARGB(255, 2, 94, 192), Color(0xff64b5f6)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(
                    255,
                    114,
                    118,
                    121,
                  ).withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                const CVHeader(),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      ProfileSection(user: user),
                      const SizedBox(height: 10),
                      InfoRow(
                        icon: Icons.email,
                        label: "الإيميل",
                        value: user.email,
                      ),
                      InfoRow(
                        icon: Icons.phone,
                        label: "الهاتف",
                        value: user.phone,
                      ),
                      Section(title: "المؤهلات العلمية", items: user.education),
                      Section(
                        title: "الخبرات التي ساتعلمها",
                        items: user.experience,
                      ),
                      Section(title: "المهارات (Skills)", items: user.skills),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () => _exportToPdf(context, user),
                        icon: const Icon(
                          Icons.picture_as_pdf,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "تحميل PDF",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
