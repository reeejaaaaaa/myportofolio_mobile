import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  final Education education;

  const EducationDetailScreen({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Edukasi"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.school_outlined,
                size: 80,
                color: Color(0xFF7C3AED),
              ),
            ),
            const SizedBox(height: 24),

            Text(
              education.institution,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            const Divider(),

            _detail("ID", education.id ?? "-"),
            _detail("Jenjang", education.level),
            _detail("Tahun Masuk", education.entryYear.toString()),
            _detail("Tahun Lulus", education.graduationYear.toString()),
            _detail("GPA", education.gpa ?? "-"),
            _detail("Skor UTBK", education.utbkScore?.toString() ?? "-"),
            _detail("Logo Path", education.logoPath),
            _detail("Experience Anchor", education.experienceAnchor),
            _detail("Urutan", education.order.toString()),
            _detail(
              "Status",
              education.isCurrent ? "Sedang menempuh pendidikan" : "Selesai",
            ),
          ],
        ),
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            value.isEmpty ? "-" : value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
