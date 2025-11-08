import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:taghreed/User.dart';
//import 'package:pdf/pdf.dart';

abstract class IPdfService {
  Future<File> generateUserCV(User user);
}

class PdfService implements IPdfService {
  @override
  Future<File> generateUserCV(User user) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Container(
          padding: const pw.EdgeInsets.all(20),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                user.name,
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                user.jobTitle,
                style: pw.TextStyle(fontSize: 18, color: PdfColors.blue),
              ),
              pw.SizedBox(height: 20),
              pw.Text("📧 الإيميل: ${user.email}"),
              pw.Text("📞 الهاتف: ${user.phone}"),
              pw.SizedBox(height: 20),
              pw.Text(
                "🎓 المؤهلات العلمية:",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: user.education.map((e) => pw.Text("- $e")).toList(),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                "💼 الخبرات التي ساتعلمها:",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: user.experience.map((e) => pw.Text("- $e")).toList(),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                "🧠 المهارات:",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: user.skills.map((e) => pw.Text("• $e")).toList(),
              ),
            ],
          ),
        ),
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/CV_${user.name}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }
}
