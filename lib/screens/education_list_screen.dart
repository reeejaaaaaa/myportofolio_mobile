import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/screens/education_detail_screen.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/screens/education_form.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';

class EducationListScreen extends StatefulWidget {
  const EducationListScreen({super.key});

  @override
  State<EducationListScreen> createState() => _EducationListScreenState();
}

class _EducationListScreenState extends State<EducationListScreen> {
  late Future<List<Education>> _educationFuture;

  @override
  void initState() {
    super.initState();

    _educationFuture = context.read<ApiClient>().getEducations();
  }

  Future<void> _refreshEducations() async {
    final future = context.read<ApiClient>().getEducations();

    setState(() {
      _educationFuture = future;
    });

    try {
      await future;
    } catch (_) {
      // Error ditampilkan oleh FutureBuilder.
    }
  }

  Future<void> _addEducation() async {
    final allowed = await ensureLoggedIn(context);

    if (!mounted || !allowed) {
      return;
    }

    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const EducationFormPage()),
    );

    if (mounted && created == true) {
      await _refreshEducations();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Edukasi"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _refreshEducations,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      drawer: const LeftDrawer(),

      floatingActionButton: FloatingActionButton(
        onPressed: _addEducation,
        child: const Icon(Icons.add),
      ),

      body: FutureBuilder<List<Education>>(
        future: _educationFuture,
        builder: (context, snapshot) {
          // Kondisi loading.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Kondisi error.
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.red,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Gagal mengambil data edukasi",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    ElevatedButton(
                      onPressed: _refreshEducations,
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              ),
            );
          }

          final educations = snapshot.data ?? [];

          // Kondisi data kosong.
          if (educations.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshEducations,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 150),
                  Icon(Icons.school_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 16),
                  Center(child: Text("Belum ada data edukasi.")),
                ],
              ),
            );
          }

          // Kondisi data berhasil diperoleh.
          return RefreshIndicator(
            onRefresh: _refreshEducations,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: educations.length,

              itemBuilder: (context, index) {
                final education = educations[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),

                    leading: const Icon(
                      Icons.school_outlined,
                      size: 36,
                      color: Color(0xFF7C3AED),
                    ),

                    title: Text(
                      education.institution,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      "${education.level}\n"
                      "${education.entryYear} - "
                      "${education.graduationYear}",
                    ),

                    trailing: const Icon(Icons.arrow_forward_ios),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EducationDetailScreen(education: education),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
