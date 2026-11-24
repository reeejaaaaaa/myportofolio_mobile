import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key});

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _startDateController = TextEditingController();

  final _endDateController = TextEditingController();

  String _institution = "";
  String _major = "";
  String _description = "";

  DateTime? _startDate;
  DateTime? _endDate;

  Future<void> _pickStartDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _startDate = picked;

        _startDateController.text =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  Future<void> _pickEndDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _endDate = picked;

        _endDateController.text =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tambah Edukasi",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),

      drawer: const LeftDrawer(),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nama Institusi",
                  hintText: "Contoh: Universitas Indonesia",
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  _institution = value;
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Nama institusi wajib diisi";
                  }

                  if (value.trim().length > 80) {
                    return "Nama institusi maksimal 80 karakter";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Jurusan / Program",
                  hintText: "Contoh: Ilmu Komputer",
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  _major = value;
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Jurusan atau program wajib diisi";
                  }

                  if (value.trim().length > 80) {
                    return "Jurusan atau program maksimal 80 karakter";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _startDateController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: "Tanggal Mulai",
                  hintText: "Pilih tanggal mulai",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: _pickStartDate,
                validator: (value) {
                  if (_startDate == null) {
                    return "Tanggal mulai wajib dipilih";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _endDateController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: "Tanggal Selesai",
                  hintText: "Pilih tanggal selesai",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: _pickEndDate,
                validator: (value) {
                  if (_endDate == null) {
                    return "Tanggal selesai wajib dipilih";
                  }

                  if (_startDate != null && _endDate!.isBefore(_startDate!)) {
                    return "Tanggal selesai tidak boleh sebelum tanggal mulai";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Deskripsi",
                  hintText: "Contoh: Fokus pada software engineering dan data science",
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                onChanged: (value) {
                  _description = value;
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Deskripsi wajib diisi";
                  }

                  if (value.trim().length > 300) {
                    return "Deskripsi maksimal 300 karakter";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Edukasi berhasil ditambahkan!"),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Institusi: $_institution"),
                                  Text("Jurusan / Program: $_major"),
                                  Text(
                                    "Tanggal Mulai: ${_startDateController.text}",
                                  ),
                                  Text(
                                    "Tanggal Selesai: ${_endDateController.text}",
                                  ),
                                  Text("Deskripsi: $_description"),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("OK"),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                  child: const Text("Simpan"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
