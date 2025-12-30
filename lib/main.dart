import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:html' as html;
import 'dart:typed_data';

void main() {
  runApp(const CVApp());
}

class CVApp extends StatelessWidget {
  const CVApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My CV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: const CVScreen(),
    );
  }
}

class CVScreen extends StatelessWidget {
  const CVScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 32),
                  _buildObjectiveSection(),
                  const SizedBox(height: 24),
                  _buildEducationSection(),
                  const SizedBox(height: 24),
                  _buildSkillsSection(),
                  const SizedBox(height: 24),
                  _buildProjectsSection(),
                  const SizedBox(height: 24),
                  _buildSoftSkillsSection(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _generatePDF(context),
        icon: const Icon(Icons.download),
        label: const Text('PDF татах'),
        backgroundColor: Colors.blue.shade700,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade100,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blue.shade700,
            child: const Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'ТҮВШИНБАЯР АМАРМЭНД',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3A8A),
            ),
          ),
          const SizedBox(height: 16),
          _buildContactItem(Icons.phone, '+976 9999 9999'),
          const SizedBox(height: 8),
          _buildContactItem(Icons.email, 'name@gmail.com'),
          const SizedBox(height: 8),
          _buildContactItem(Icons.code, 'github.com/username'),
          const SizedBox(height: 8),
          _buildContactItem(Icons.business, 'linkedin.com/in/username'),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18, color: Colors.blue.shade700),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
      ],
    );
  }

  Widget _buildObjectiveSection() {
    return _buildSection(
      title: 'Career Objective',
      icon: Icons.flag,
      child: Text(
        'Program hojuuleltin chigleleree suraltsaj bui 3-r kursiin oyuutan. Mobile bolon Web hojuuleltend sonirholtoi, bagiin orchind hurdan suraltsaj, bodit tosl deer turshlaga hurimtluulah zorilgotoi.',
        style: TextStyle(
          fontSize: 15,
          height: 1.6,
          color: Colors.grey.shade800,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }

  Widget _buildEducationSection() {
    return _buildSection(
      title: 'Education',
      icon: Icons.school,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mongol Ulsiin Ih Surguuli',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildInfoRow('Mergejil:', 'Program hangamj'),
          _buildInfoRow('Kurs:', '3-r kurs'),
          _buildInfoRow('Golch dun:', '3.2'),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    return _buildSection(
      title: 'Technical Skills',
      icon: Icons.code,
      child: Column(
        children: [
          _buildSkillRow('Programming:', 'Java, Dart, SQL, Python'),
          _buildSkillRow('Mobile:', 'Flutter (Intermediate)'),
          _buildSkillRow('Web:', 'HTML, CSS, JavaScript, React'),
          _buildSkillRow('Database:', 'MySQL, MSSQL, Firebase'),
          _buildSkillRow('Tools:', 'Git, GitHub, VS Code, Android Studio'),
        ],
      ),
    );
  }

  Widget _buildProjectsSection() {
    return _buildSection(
      title: 'Projects',
      icon: Icons.work,
      child: Column(
        children: [
          _buildProjectCard(
            'RetailDB Management System',
            'MSSQL deer olon husnegttei ugugdliin san. Borluulalt, baraa material, hereglegchiin udirdlaga',
          ),
          const SizedBox(height: 12),
          _buildProjectCard(
            'Flutter Mobile App',
            'Login, Registration, CRUD funkts buhii mobile application. Firebase backend ashiglasan',
          ),
          const SizedBox(height: 12),
          _buildProjectCard(
            'Java Maven Project',
            'JUnit testuud, CI/CD pipeline ashiglasan enterprise level tuslul',
          ),
        ],
      ),
    );
  }

  Widget _buildSoftSkillsSection() {
    return _buildSection(
      title: 'Soft Skills',
      icon: Icons.psychology,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          _buildSkillChip('Bagaar ajillah chadvar'),
          _buildSkillChip('Asuudal shiidverleh'),
          _buildSkillChip('Hurdan suraltsagch'),
          _buildSkillChip('Hariutslagatai'),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue.shade700, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(String title, String description) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: Colors.blue.shade700, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        skill,
        style: TextStyle(
          fontSize: 14,
          color: Colors.blue.shade900,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Future<void> _generatePDF(BuildContext context) async {
    try {
      final pdf = pw.Document();

      // Load a font that supports Latin characters
      final fontData = await rootBundle.load('fonts/static/Roboto-Regular.ttf');
      final ttf = pw.Font.ttf(fontData);

      final ByteData data = await rootBundle.load('assets/profile.png');
      final Uint8List imageBytes = data.buffer.asUint8List();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.zero,
          build: (context) {
            return pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                // Left sidebar (30%) - Full height
                pw.Container(
                  width: 180,
                  color: const PdfColor.fromInt(0xFF1E3A8A),
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.all(20),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        // Name initials instead of image
                        pw.Center(
                          child: pw.Container(
                            width: 100,
                            height: 100,
                            decoration: pw.BoxDecoration(
                              shape: pw.BoxShape.circle,
                              image: pw.DecorationImage(
                                image: pw.MemoryImage(
                                  // Load your image bytes here
                                  imageBytes,
                                ),
                                fit: pw.BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        pw.SizedBox(height: 20),

                        // Contact
                        _buildPDFSidebarSection('CONTACT', ttf),
                        _buildPDFSidebarItem('Phone', '+976 8033 9891', ttf),
                        _buildPDFSidebarItem(
                          'Email',
                          'amarmend.11b@gmail.com',
                          ttf,
                        ),
                        pw.SizedBox(height: 15),

                        // Links
                        _buildPDFSidebarSection('LINKS', ttf),
                        _buildPDFSidebarItem(
                          'GitHub',
                          'github.com/Nonsense727',
                          ttf,
                        ),
                        _buildPDFSidebarItem(
                          'GitLab',
                          'https://gitlab.com/b232270036',
                          ttf,
                        ),
                        pw.SizedBox(height: 15),

                        // Skills Chart
                        _buildPDFSidebarSection('SKILLS LEVEL', ttf),
                        pw.SizedBox(height: 10),
                        _buildSkillBar('Java', 0.7, ttf),
                        pw.SizedBox(height: 8),
                        _buildSkillBar('Flutter', 0.8, ttf),
                        pw.SizedBox(height: 8),
                        _buildSkillBar('SQL', 0.65, ttf),
                        pw.SizedBox(height: 8),
                        _buildSkillBar('Web Dev', 0.8, ttf),
                        pw.SizedBox(height: 15),

                        // Tech Stack
                        _buildPDFSidebarSection('TECH STACK', ttf),
                        pw.Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildTechBadge('Java', ttf),
                            _buildTechBadge('Python', ttf),
                            _buildTechBadge('SQL', ttf),
                            _buildTechBadge('Flutter', ttf),
                            _buildTechBadge('Git', ttf),
                            _buildTechBadge('C', ttf),
                            _buildTechBadge('React', ttf),
                            _buildTechBadge('MongoDB', ttf),
                          ],
                        ),
                        pw.SizedBox(height: 15),

                        // Languages
                        _buildPDFSidebarSection('LANGUAGES', ttf),
                        pw.SizedBox(height: 10),
                        _buildLanguageBar('Mongolian', 1.0, ttf),
                        pw.SizedBox(height: 5),
                        _buildLanguageBar('English', 0.7, ttf),

                        pw.Spacer(),
                        pw.Container(
                          margin: const pw.EdgeInsets.only(top: 20),
                          alignment: pw.Alignment.center,
                          child: pw.Text(
                            'Flutter-р бүтээв',
                            style: pw.TextStyle(
                              fontSize: 9,
                              color: PdfColors.blue300,
                              fontStyle: pw.FontStyle.italic,
                              font: ttf,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Right content (70%) - Full height
                pw.Expanded(
                  child: pw.Container(
                    color: PdfColors.white,
                    child: pw.Padding(
                      padding: const pw.EdgeInsets.all(30),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          // Name and Title
                          pw.Text(
                            'ТҮВШИНБАЯР АМАРМЭНД',
                            style: pw.TextStyle(
                              fontSize: 32,
                              fontWeight: pw.FontWeight.bold,
                              color: const PdfColor.fromInt(0xFF1E3A8A),
                              font: ttf,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            'Software Engineering Student',
                            style: pw.TextStyle(
                              fontSize: 16,
                              color: PdfColors.grey700,
                              font: ttf,
                            ),
                          ),
                          pw.SizedBox(height: 20),

                          // Career Objective
                          _buildPDFMainSection('CAREER OBJECTIVE', ttf),
                          pw.Text(
                            'Програм хангамжийн чиглэлээр суралцаж буй 3-р курсийн оюутан. Mobile болон Web хөгжүүлэлтийн мэдлэгтэй. Багийн орчинд хурдан дасан зохицож, бодит төсөл дээр ажиллан мэдлэг, ур чадвараа хөгжүүлэх зорилготой.',
                            style: pw.TextStyle(
                              fontSize: 11,
                              height: 1.5,
                              font: ttf,
                            ),
                            textAlign: pw.TextAlign.justify,
                          ),
                          pw.SizedBox(height: 20),

                          // Education
                          _buildPDFMainSection('EDUCATION', ttf),
                          _buildEducationItem(
                            'ШУТИС Мэдээлэл холбоо технологийн сургууль',
                            'Программ хангамжийн инженернерчлэл',
                            '3-р курс',
                            'GPA: 3.4',
                            ttf,
                          ),
                          pw.SizedBox(height: 20),

                          // Technical Skills
                          _buildPDFMainSection('TECHNICAL SKILLS', ttf),
                          pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Expanded(
                                child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                    _buildPDFSkillItem(
                                      'Programming',
                                      'Java, Dart, SQL, Python',
                                      ttf,
                                    ),
                                    _buildPDFSkillItem(
                                      'Mobile',
                                      'Flutter (Intermediate)',
                                      ttf,
                                    ),
                                    _buildPDFSkillItem(
                                      'Web',
                                      'HTML, CSS, JavaScript',
                                      ttf,
                                    ),
                                  ],
                                ),
                              ),
                              pw.SizedBox(width: 20),
                              pw.Expanded(
                                child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                    _buildPDFSkillItem(
                                      'Database',
                                      'MongoDB, MSSQL, Firebase',
                                      ttf,
                                    ),
                                    _buildPDFSkillItem(
                                      'Tools',
                                      'Git, GitHub, VS Code, Android Studio',
                                      ttf,
                                    ),
                                    _buildPDFSkillItem(
                                      'Other',
                                      'Figma, Visual Paradigm',
                                      ttf,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 20),

                          // Projects
                          _buildPDFMainSection('PROJECTS', ttf),
                          _buildProjectItem(
                            'Эмийн жор үүсгэх апп /Flutter/',
                            'Firebase backend ашигласан Login, Registration, CRUD функц бүхий мобайл апп. Нэмэлтээр тунгийн тооцоолуур болон анимаци ашигласан UI/UX дизайнтай.',
                            ttf,
                          ),
                          pw.SizedBox(height: 10),
                          _buildProjectItem(
                            'Сурагчийн болон багшийн хичээлийн удирдлагын систем /React, MongoDB/',
                            'Tailwind CSS ашигласан responsive web application. SwaggerAPI ашиглан бэлэн endpoint холболт хийсэн. Мөн MongoDB ашиглан swaggerAPI-д байхгүй өөрийн систем дэх API холболтыг хийсэн.',
                            ttf,
                          ),
                          pw.SizedBox(height: 20),

                          // Soft Skills
                          _buildPDFMainSection('SOFT SKILLS', ttf),
                          pw.Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              _buildSoftSkillBadge('Багаар ажиллах', ttf),
                              _buildSoftSkillBadge('Илтгэл тавих', ttf),
                              _buildSoftSkillBadge('Түргэн суралцах', ttf),
                              _buildSoftSkillBadge('Хариуцлагатай', ttf),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );

      // Generate PDF bytes
      final Uint8List pdfBytes = await pdf.save();

      // Create blob and download link for web
      final blob = html.Blob([pdfBytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', 'Professional_CV.pdf')
        ..click();
      html.Url.revokeObjectUrl(url);

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PDF amjilttai tatagdlaa!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Aldaa garlaa: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // PDF Helper Widgets
  pw.Widget _buildPDFSidebarSection(String title, pw.Font font) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 12,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.white,
          letterSpacing: 1,
          font: font,
        ),
      ),
    );
  }

  pw.Widget _buildPDFSidebarItem(String label, String value, pw.Font font) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 9,
              color: PdfColors.blue100,
              font: font,
            ),
          ),
          pw.SizedBox(height: 2),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: 9,
              color: PdfColors.white,
              font: font,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildSkillBar(String skill, double level, pw.Font font) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          skill,
          style: pw.TextStyle(fontSize: 9, color: PdfColors.white, font: font),
        ),
        pw.SizedBox(height: 3),
        pw.Container(
          width: 140,
          height: 6,
          decoration: const pw.BoxDecoration(color: PdfColors.blue200),
          child: pw.Row(
            children: [
              pw.Container(
                width: 140 * level,
                height: 6,
                color: PdfColors.amber,
              ),
            ],
          ),
        ),
      ],
    );
  }

  pw.Widget _buildLanguageBar(String language, double level, pw.Font font) {
    return pw.Row(
      children: [
        pw.Expanded(
          child: pw.Text(
            language,
            style: pw.TextStyle(
              fontSize: 9,
              color: PdfColors.white,
              font: font,
            ),
          ),
        ),
        pw.Text(
          '${(level * 100).toInt()}%',
          style: pw.TextStyle(
            fontSize: 9,
            color: PdfColors.amber,
            fontWeight: pw.FontWeight.bold,
            font: font,
          ),
        ),
      ],
    );
  }

  pw.Widget _buildTechBadge(String tech, pw.Font font) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: const pw.BoxDecoration(color: PdfColors.blue800),
      child: pw.Text(
        tech,
        style: pw.TextStyle(fontSize: 8, color: PdfColors.white, font: font),
      ),
    );
  }

  pw.Widget _buildPDFMainSection(String title, pw.Font font) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 12),
      padding: const pw.EdgeInsets.only(bottom: 8),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: PdfColors.blue300, width: 2),
        ),
      ),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: const PdfColor.fromInt(0xFF1E3A8A),
          letterSpacing: 1,
          font: font,
        ),
      ),
    );
  }

  pw.Widget _buildEducationItem(
    String school,
    String major,
    String year,
    String gpa,
    pw.Font font,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          school,
          style: pw.TextStyle(
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
            font: font,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          '$major | $year | $gpa',
          style: pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey700,
            font: font,
          ),
        ),
      ],
    );
  }

  pw.Widget _buildPDFSkillItem(String category, String skills, pw.Font font) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: 4,
            height: 4,
            margin: const pw.EdgeInsets.only(top: 4, right: 8),
            decoration: const pw.BoxDecoration(
              color: PdfColors.blue700,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.Expanded(
            child: pw.RichText(
              text: pw.TextSpan(
                children: [
                  pw.TextSpan(
                    text: '$category: ',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      font: font,
                    ),
                  ),
                  pw.TextSpan(
                    text: skills,
                    style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey700,
                      font: font,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildProjectItem(String title, String description, pw.Font font) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: const pw.BoxDecoration(
        color: PdfColors.blue50,
        border: pw.Border(
          left: pw.BorderSide(color: PdfColors.blue700, width: 3),
        ),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
              font: font,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            description,
            style: pw.TextStyle(
              fontSize: 10,
              color: PdfColors.grey700,
              height: 1.4,
              font: font,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildSoftSkillBadge(String skill, pw.Font font) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: const pw.BoxDecoration(color: PdfColors.blue100),
      child: pw.Text(
        skill,
        style: pw.TextStyle(
          fontSize: 10,
          color: const PdfColor.fromInt(0xFF1E3A8A),
          font: font,
        ),
      ),
    );
  }
}

// pubspec.yaml:
// dependencies:
//   flutter:
//     sdk: flutter
//   pdf: ^3.10.4
//
// flutter:
//   fonts:
//     - family: Roboto
//       fonts:
//         - asset: fonts/Roboto-Regular.ttf
