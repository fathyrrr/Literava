import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/book.dart';
import '../providers/library_provider.dart';
import '../widgets/book_cover_image.dart';
import 'book_reading_screen.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibraryProvider>();
    final isFav = provider.isFavorite(book.id);
    final currentStatus = provider.getBookStatus(book.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        elevation: 0,
        title: Text(
          'Detail Buku',
          style: GoogleFonts.ebGaramond(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : AppColors.onSurfaceVariant,
            ),
            onPressed: () {
              provider.toggleFavorite(book.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFav
                        ? 'Dihapus dari daftar favorit'
                        : 'Ditambahkan ke daftar favorit',
                    style: GoogleFonts.manrope(fontSize: 13),
                  ),
                  duration: const Duration(seconds: 1),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Gambar Sampul Buku
            Center(
              child: Container(
                width: 170,
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: BookCoverImage(
                    imageUrl: book.coverImageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Judul & Penulis
            Text(
              book.title,
              textAlign: TextAlign.center,
              style: GoogleFonts.ebGaramond(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.onSurface,
                height: 1.2,
              ),
            ),
            if (book.subtitle.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                book.subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.ebGaramond(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 6),
            Text(
              '${book.author} (${book.year})',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 20),

            // Kartu Ringkasan Info (Kategori, Halaman, Rating)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x33D8D0C8)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _InfoItem(
                    label: 'Kategori',
                    value: book.category,
                    icon: Icons.category,
                  ),
                  Container(width: 1, height: 32, color: const Color(0x33D8D0C8)),
                  _InfoItem(
                    label: 'Halaman',
                    value: '${book.pages} hlm',
                    icon: Icons.auto_stories,
                  ),
                  Container(width: 1, height: 32, color: const Color(0x33D8D0C8)),
                  _InfoItem(
                    label: 'Rating',
                    value: '${book.rating} / 5.0',
                    icon: Icons.star,
                    iconColor: const Color(0xFFD97706),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Pengatur Status Membaca (Rak Saya)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x33D8D0C8)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x06000000),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: LibraryProvider.getStatusColor(currentStatus).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      LibraryProvider.getStatusIcon(currentStatus),
                      size: 20,
                      color: LibraryProvider.getStatusColor(currentStatus),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'STATUS MEMBACA',
                          style: GoogleFonts.manrope(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          LibraryProvider.getStatusLabel(currentStatus),
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: LibraryProvider.getStatusColor(currentStatus),
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    tooltip: 'Ubah Status Membaca',
                    onSelected: (newStatus) {
                      if (newStatus == 'remove') {
                        provider.setBookStatus(book.id, null);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Buku dihapus dari rak membaca',
                              style: GoogleFonts.manrope(fontSize: 13),
                            ),
                            duration: const Duration(seconds: 1),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      } else {
                        provider.setBookStatus(book.id, newStatus);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Status diubah menjadi "${LibraryProvider.getStatusLabel(newStatus)}"',
                              style: GoogleFonts.manrope(fontSize: 13),
                            ),
                            duration: const Duration(seconds: 1),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: LibraryProvider.statusReading,
                        child: Text('📖 Sedang Dibaca'),
                      ),
                      const PopupMenuItem(
                        value: LibraryProvider.statusWantToRead,
                        child: Text('📌 Ingin Dibaca'),
                      ),
                      const PopupMenuItem(
                        value: LibraryProvider.statusFinished,
                        child: Text('✅ Selesai Dibaca'),
                      ),
                      const PopupMenuDivider(),
                      const PopupMenuItem(
                        value: 'remove',
                        child: Text(
                          '❌ Hapus dari Rak',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0x33D8D0C8)),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Ubah',
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_drop_down,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Kartu Sinopsis
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x33D8D0C8)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sinopsis & Ringkasan',
                    style: GoogleFonts.ebGaramond(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.description,
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      height: 1.6,
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Tombol Mulai Membaca
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookReadingScreen(book: book),
                    ),
                  );
                },
                icon: const Icon(Icons.chrome_reader_mode),
                label: Text(
                  'BACA BUKU SEKARANG',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? iconColor;

  const _InfoItem({
    required this.label,
    required this.value,
    required this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: iconColor ?? AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 10,
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
