import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';

class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key});

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _institutionController = TextEditingController();
  final _entryYearController = TextEditingController();
  final _graduationYearController = TextEditingController();
  final _gpaController = TextEditingController();
  final _utbkScoreController = TextEditingController();
  final _logoPathController = TextEditingController();
  final _anchorController = TextEditingController();
  final _orderController = TextEditingController(text: '0');

  String _level = 'undergraduate';

  bool _isCurrent = false;
  bool _isSubmitting = false;

  Future<void> _submit() async {
    if (_isSubmitting) {
      return;
    }

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final authState = context.read<AuthState>();
    final apiClient = context.read<ApiClient>();

    setState(() {
      _isSubmitting = true;
    });

    try {
      final loggedIn = await ensureLoggedIn(context);

      if (!mounted || !loggedIn) {
        return;
      }

      final token = authState.token;

      if (token == null) {
        return;
      }

      final newEducation = Education(
        institution: _institutionController.text.trim(),
        level: _level,
        entryYear: int.parse(_entryYearController.text.trim()),
        graduationYear: int.parse(_graduationYearController.text.trim()),
        gpa: _gpaController.text.trim().isEmpty
            ? null
            : _gpaController.text.trim(),
        utbkScore: int.tryParse(_utbkScoreController.text.trim()),
        logoPath: _logoPathController.text.trim(),
        experienceAnchor: _anchorController.text.trim(),
        order: int.parse(_orderController.text.trim()),
        isCurrent: _isCurrent,
      );

      final createdEducation = await apiClient.createEducation(
        newEducation,
        token: token,
      );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${createdEducation.institution} berhasil ditambahkan!',
          ),
        ),
      );

      Navigator.pop(context, true);
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }

      if (error.statusCode == 401) {
        authState.clearSession();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sesi login tidak valid. Silakan login kembali.'),
          ),
        );

        await ensureLoggedIn(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menambahkan edukasi: ${error.message}'),
          ),
        );
      }
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Terjadi kesalahan. Periksa koneksi ke server.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  String? _validateYear(String? value) {
    final year = int.tryParse(value?.trim() ?? '');

    if (year == null || year < 1950 || year > 2100) {
      return 'Masukkan tahun yang valid';
    }

    return null;
  }

  String? _validateGraduationYear(String? value) {
    final error = _validateYear(value);

    if (error != null) {
      return error;
    }

    final entryYear = int.tryParse(_entryYearController.text.trim());

    final graduationYear = int.parse(value!.trim());

    if (entryYear != null && graduationYear < entryYear) {
      return 'Tahun lulus tidak boleh sebelum tahun masuk';
    }

    return null;
  }

  String? _validateGpa(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final gpa = double.tryParse(value.trim());

    if (gpa == null ||
        !gpa.isFinite ||
        gpa < 0 ||
        gpa > 4 ||
        !RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(value.trim())) {
      return 'GPA harus 0 - 4 dengan maksimal 2 desimal';
    }

    return null;
  }

  String? _validateNonNegativeInteger(String? value) {
    final number = int.tryParse(value?.trim() ?? '');

    if (number == null || number < 0) {
      return 'Masukkan bilangan bulat nonnegatif';
    }

    return null;
  }

  @override
  void dispose() {
    _institutionController.dispose();
    _entryYearController.dispose();
    _graduationYearController.dispose();
    _gpaController.dispose();
    _utbkScoreController.dispose();
    _logoPathController.dispose();
    _anchorController.dispose();
    _orderController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Edukasi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextFormField(
                controller: _institutionController,
                decoration: const InputDecoration(
                  labelText: 'Nama Institusi',
                  hintText: 'Universitas Indonesia',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama institusi wajib diisi';
                  }

                  if (value.trim().length > 255) {
                    return 'Maksimal 255 karakter';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: _level,
                decoration: const InputDecoration(
                  labelText: 'Jenjang Pendidikan',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'junior-high',
                    child: Text('Junior High School'),
                  ),
                  DropdownMenuItem(
                    value: 'senior-high',
                    child: Text('Senior High School'),
                  ),
                  DropdownMenuItem(
                    value: 'undergraduate',
                    child: Text('Undergraduate'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _level = value ?? 'undergraduate';
                  });
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _entryYearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun Masuk',
                  hintText: '2025',
                  border: OutlineInputBorder(),
                ),
                validator: _validateYear,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _graduationYearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun Lulus / Target Lulus',
                  hintText: '2029',
                  border: OutlineInputBorder(),
                ),
                validator: _validateGraduationYear,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _gpaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'GPA (Optional)',
                  hintText: '3.85',
                  border: OutlineInputBorder(),
                ),
                validator: _validateGpa,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _utbkScoreController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Skor UTBK (Optional)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return null;
                  }

                  return _validateNonNegativeInteger(value);
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _logoPathController,
                decoration: const InputDecoration(
                  labelText: 'Logo Path (Optional)',
                  hintText: 'images/ui.png',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if ((value?.trim().length ?? 0) > 255) {
                    return 'Maksimal 255 karakter';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _anchorController,
                decoration: const InputDecoration(
                  labelText: 'Experience Anchor',
                  hintText: 'universitas-indonesia',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Experience anchor wajib diisi';
                  }

                  if (value.trim().length > 30) {
                    return 'Maksimal 30 karakter';
                  }

                  if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(value.trim())) {
                    return 'Gunakan huruf, angka, - atau _';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _orderController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Urutan',
                  border: OutlineInputBorder(),
                ),
                validator: _validateNonNegativeInteger,
              ),

              const SizedBox(height: 16),

              SwitchListTile(
                title: const Text('Sedang menempuh pendidikan'),
                value: _isCurrent,
                onChanged: (value) {
                  setState(() {
                    _isCurrent = value;
                  });
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Simpan Edukasi'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
