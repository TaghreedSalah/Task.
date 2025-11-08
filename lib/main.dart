//import 'dart:io';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
//import 'package:pdf/widgets.dart' as pw;
// ignore: depend_on_referenced_packages
//import 'package:path_provider/path_provider.dart';
import 'package:taghreed/CVs.dart';
import 'package:taghreed/IP.dart';
import 'package:taghreed/IU.dart';
//import 'package:taghreed/User.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CVScreen(userService: MockUserService(), pdfService: PdfService()),
    );
  }
}
