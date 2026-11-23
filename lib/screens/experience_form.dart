import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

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

  /// Dialog hanya dibuka ketika seluruh input lolos validasi.
  void _showSummary() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Ringkasan Pengalaman'),
          content: SingleChildScrollView(
            child: Text(
              'Nama Pengalaman: ${_title.trim()}\n\n'
              'Deskripsi: ${_description.trim()}\n\n'
              'Kategori: ${_categories[_category]}\n\n'
              'URL Gambar: '
              '${_thumbnail.trim().isEmpty ? "Tidak diisi" : _thumbnail.trim()}',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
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
                onChanged: (value) {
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
                onPressed: _showSummary,
                child: const Text('Simpan'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
