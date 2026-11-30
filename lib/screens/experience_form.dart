import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';

/// Halaman formulir untuk menambahkan pengalaman portofolio.
class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _description = '';
  String _category = 'full-time';
  String _thumbnail = '';
  bool _isSubmitting = false;

  // Key sesuai nilai model Django, value untuk label pada tampilan.
  static const Map<String, String> _categories = {
    'internship': 'Internship',
    'research': 'Research',
    'volunteer': 'Volunteer',
    'part-time': 'Part-Time',
    'full-time': 'Full-Time',
    'freelance': 'Freelance',
  };

  /// URL gambar opsional, tetapi jika diisi harus memenuhi aturan format.
  String? _validateThumbnail(String? value) {
    final input = value?.trim() ?? '';

    if (input.isEmpty) {
      return null;
    }

    if (input.length > 200) {
      return 'URL gambar maksimal 200 karakter!';
    }

    final uri = Uri.tryParse(input);
    const allowedSchemes = ['http', 'https', 'ftp', 'ftps'];

    if (uri == null ||
        !allowedSchemes.contains(uri.scheme) ||
        uri.host.isEmpty ||
        RegExp(r'\s').hasMatch(input)) {
      return 'Masukkan URL lengkap, contoh: https://example.com/foto.png';
    }

    return null;
  }

  /// Memvalidasi formulir dan mengirim pengalaman ke API
  /// menggunakan autentikasi token.
  Future<void> _submit() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    final experience = Experience(
      title: _title.trim(),
      description: _description.trim(),
      category: _category,
      thumbnail: _thumbnail.trim(),
    );

    setState(() => _isSubmitting = true);

    try {
      if (!await ensureLoggedIn(context) || !mounted) return;

      final auth = context.read<AuthState>();
      final token = auth.token;

      if (token == null) return;

      final created = await context.read<ApiClient>().createExperience(
        experience,
        token: token,
      );

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Pengalaman berhasil ditambahkan!'),
          content: Text('${created.title} sudah tersimpan di Django.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );

      if (!mounted) return;

      Navigator.pushReplacement<void, void>(
        context,
        MaterialPageRoute<void>(
          builder: (context) => const ExperienceListScreen(),
        ),
      );
    } on ApiException catch (error) {
      if (!mounted) return;

      if (error.statusCode == 401) {
        try {
          await context.read<AuthState>().logout();
        } catch (_) {
          // AuthState clears the local token in finally.
        }

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sesi tidak valid. Silakan login kembali.'),
          ),
        );

        await ensureLoggedIn(context);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.userMessage)));
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Gagal memproses permintaan. Periksa koneksi dan daftar pengalaman sebelum mencoba lagi.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Add Experience Form'),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Tambah Pengalaman',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Nama pengalaman.
              TextFormField(
                enabled: !_isSubmitting,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengalaman',
                  hintText: 'Software Engineering Intern',
                  helperText: 'Maksimal 255 karakter.',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                onChanged: (value) {
                  setState(() {
                    _title = value;
                  });
                },
                validator: (value) {
                  final input = value?.trim() ?? '';

                  if (input.isEmpty) {
                    return 'Nama pengalaman tidak boleh kosong!';
                  }

                  if (input.length > 255) {
                    return 'Nama pengalaman maksimal 255 karakter!';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Deskripsi pengalaman.
              TextFormField(
                enabled: !_isSubmitting,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  hintText: 'Ceritakan pengalamanmu...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                keyboardType: TextInputType.multiline,
                onChanged: (value) {
                  setState(() {
                    _description = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi tidak boleh kosong!';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Pilihan kategori mengikuti model Experience pada web.
              DropdownButtonFormField<String>(
                initialValue: _category,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: _categories.entries.map((entry) {
                  return DropdownMenuItem<String>(
                    value: entry.key,
                    child: Text(entry.value),
                  );
                }).toList(),
                onChanged: _isSubmitting
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() {
                            _category = value;
                          });
                        }
                      },
                validator: (value) {
                  if (value == null || !_categories.containsKey(value)) {
                    return 'Pilih kategori yang tersedia!';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),

              // URL gambar boleh dikosongkan.
              TextFormField(
                enabled: !_isSubmitting,
                decoration: const InputDecoration(
                  labelText: 'URL Gambar (opsional)',
                  hintText: 'https://example.com/foto.png',
                  helperText: 'Maksimal 200 karakter jika diisi.',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.url,
                onChanged: (value) {
                  setState(() {
                    _thumbnail = value;
                  });
                },
                validator: _validateThumbnail,
              ),
              const SizedBox(height: 24),

              // Pratinjau diperbarui ketika pengguna mengubah isian form.
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pratinjau Pengalaman',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Nama: ${_title.trim().isEmpty ? "Belum diisi" : _title.trim()}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text('Kategori: ${_categories[_category]}'),
                      const SizedBox(height: 8),
                      Text(
                        'Deskripsi: '
                        '${_description.trim().isEmpty ? "Belum diisi" : _description.trim()}',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'URL Gambar: '
                        '${_thumbnail.trim().isEmpty ? "Tidak diisi" : _thumbnail.trim()}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submit,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Simpan'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
