import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  String _formatDate(DateTime? date) {
    if (date == null) return 'Belum ditentukan';

    return date.toLocal().toString().split('.').first;
  }

  Widget _buildField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          SelectableText(
            value.isEmpty ? '-' : value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pengalaman'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (experience.thumbnail.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                experience.thumbnail,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 120,
                    child: Center(
                      child: Icon(Icons.broken_image_outlined, size: 48),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
          Text(
            experience.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),
          _buildField('Deskripsi', experience.description),
          _buildField('Kategori', experience.categoryDisplay),
          _buildField('Kode kategori', experience.category),
          _buildField('ID', experience.id ?? '-'),
          _buildField('URL gambar', experience.thumbnail),
          _buildField('Waktu dibuat', _formatDate(experience.startedAt)),
          _buildField('Waktu berakhir', _formatDate(experience.endedAt)),
          _buildField(
            'Status',
            experience.isOngoing ? 'Berlangsung' : 'Selesai',
          ),
          _buildField('Jumlah star', experience.starCount.toString()),
          _buildField(
            'Sudah diberi star',
            experience.isStarred ? 'Ya' : 'Tidak',
          ),
          _buildField('Pemberi star', experience.starredByNames),
        ],
      ),
    );
  }
}
