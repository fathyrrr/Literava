import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/book.dart';
import '../providers/library_provider.dart';
import '../widgets/book_cover_image.dart';
import 'book_detail_screen.dart';
import 'book_reading_screen.dart';
import 'profile_screen.dart';

class ShelfScreen extends StatelessWidget {
  const ShelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibraryProvider>();
    final currentStatus = provider.selectedShelfStatus;
    final books = provider.getBooksByStatus(currentStatus);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header Layar Rak Saya
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 16, 16),
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerLow,
                border: Border(
                  bottom: BorderSide(color: Color(0x22D8D0C8), width: 1),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x228D5B4C),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.collections_bookmark_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'RAK SAYA',
                          style: GoogleFonts.cinzel(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.0,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Kelola status & progres membaca',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                    ),
                    tooltip: 'Tentang Aplikasi & Profil',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfileScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Tab Pilihan Status Membaca
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: AppColors.background,
              child: Row(
                children: [
                  _StatusTabItem(
                    label: 'Sedang Dibaca',
                    status: LibraryProvider.statusReading,
                    icon: Icons.auto_stories_rounded,
                    count: provider.countBooksByStatus(LibraryProvider.statusReading),
                    isSelected: currentStatus == LibraryProvider.statusReading,
                    onTap: () => provider.setSelectedShelfStatus(LibraryProvider.statusReading),
                  ),
                  const SizedBox(width: 8),
                  _StatusTabItem(
                    label: 'Ingin Dibaca',
                    status: LibraryProvider.statusWantToRead,
                    icon: Icons.bookmark_border_rounded,
                    count: provider.countBooksByStatus(LibraryProvider.statusWantToRead),
                    isSelected: currentStatus == LibraryProvider.statusWantToRead,
                    onTap: () => provider.setSelectedShelfStatus(LibraryProvider.statusWantToRead),
                  ),
                  const SizedBox(width: 8),
                  _StatusTabItem(
                    label: 'Selesai',
                    status: LibraryProvider.statusFinished,
                    icon: Icons.check_circle_outline_rounded,
                    count: provider.countBooksByStatus(LibraryProvider.statusFinished),
                    isSelected: currentStatus == LibraryProvider.statusFinished,
                    onTap: () => provider.setSelectedShelfStatus(LibraryProvider.statusFinished),
                  ),
                ],
              ),
            ),

            // Daftar Buku Sesuai Status
            Expanded(
              child: books.isEmpty
                  ? _EmptyShelfView(status: currentStatus)
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      itemCount: books.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final book = books[index];
                        return _ShelfBookCard(book: book);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusTabItem extends StatelessWidget {
  final String label;
  final String status;
  final IconData icon;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _StatusTabItem({
    required this.label,
    required this.status,
    required this.icon,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? AppColors.primary : const Color(0x33D8D0C8),
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 15,
                    color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 0.25)
                          : AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$count',
                      style: GoogleFonts.manrope(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  color: isSelected ? Colors.white : AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShelfBookCard extends StatelessWidget {
  final Book book;

  const _ShelfBookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibraryProvider>();
    final currentStatus = provider.getBookStatus(book.id);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x22D8D0C8)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BookDetailScreen(book: book)),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sampul Buku
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 65,
                    height: 95,
                    child: BookCoverImage(
                      imageUrl: book.coverImageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // Info & Aksi Buku
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Kategori & Tahun
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              book.category.toUpperCase(),
                              style: GoogleFonts.manrope(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            book.year,
                            style: GoogleFonts.manrope(
                              fontSize: 11,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Judul
                      Text(
                        book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ebGaramond(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),

                      // Penulis
                      Text(
                        book.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Baris Aksi Cepat
                      Row(
                        children: [
                          // Tombol Ubah Status
                          PopupMenuButton<String>(
                            tooltip: 'Ubah Status Membaca',
                            onSelected: (newStatus) {
                              if (newStatus == 'remove') {
                                provider.setBookStatus(book.id, null);
                              } else {
                                provider.setBookStatus(book.id, newStatus);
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
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: LibraryProvider.getStatusColor(currentStatus)
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: LibraryProvider.getStatusColor(currentStatus)
                                      .withValues(alpha: 0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    LibraryProvider.getStatusIcon(currentStatus),
                                    size: 13,
                                    color: LibraryProvider.getStatusColor(currentStatus),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    LibraryProvider.getStatusLabel(currentStatus),
                                    style: GoogleFonts.manrope(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: LibraryProvider.getStatusColor(currentStatus),
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  Icon(
                                    Icons.arrow_drop_down,
                                    size: 14,
                                    color: LibraryProvider.getStatusColor(currentStatus),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Spacer(),

                          // Tombol Baca Sekarang
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BookReadingScreen(book: book),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(6),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              child: Row(
                                children: [
                                  Text(
                                    'Baca',
                                    style: GoogleFonts.manrope(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  const Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 10,
                                    color: AppColors.primary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyShelfView extends StatelessWidget {
  final String status;

  const _EmptyShelfView({required this.status});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<LibraryProvider>();
    final statusLabel = LibraryProvider.getStatusLabel(status);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0x33D8D0C8)),
              ),
              child: Icon(
                LibraryProvider.getStatusIcon(status),
                size: 44,
                color: AppColors.primary.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Belum Ada Buku di "$statusLabel"',
              style: GoogleFonts.ebGaramond(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Pilih buku dari katalog dan atur status membacanya untuk menyimpannya di rak ini.',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 12,
                color: AppColors.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                provider.setNavIndex(0); // Kembali ke Katalog
              },
              icon: const Icon(Icons.menu_book, size: 16),
              label: Text(
                'Jelajahi Katalog Buku',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
