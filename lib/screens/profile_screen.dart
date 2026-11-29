import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        elevation: 0,
        title: Text(
          'Profil & Tentang',
          style: GoogleFonts.ebGaramond(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kartu Profil Mahasiswa
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0x33D8D0C8)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x08000000),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.primaryContainer,
                    child: const Icon(
                      Icons.person,
                      size: 36,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Proyek Pemrograman Mobile',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Literava Library',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Aplikasi Katalog & Pembaca Buku Offline',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Fitur-fitur Aplikasi
            Text(
              'FITUR & STRUKTUR PEMROGRAMAN',
              style: GoogleFonts.cinzel(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            _FeatureTile(
              icon: Icons.data_object,
              title: 'Pemodelan Data OOP (Class & Properties)',
              subtitle: 'Model Book dan BookChapter terstruktur rapi dengan tipe data Dart standar.',
            ),
            _FeatureTile(
              icon: Icons.grid_view,
              title: 'Tampilan Grid & Card Responsif',
              subtitle: 'Menampilkan 16 buku klasik dengan GridView.builder dan gambar sampul lokal.',
            ),
            _FeatureTile(
              icon: Icons.search,
              title: 'Pencarian & Filter Kategori Dinamis',
              subtitle: 'Filter kata kunci dan kategori langsung menggunakan method collection .where().',
            ),
            _FeatureTile(
              icon: Icons.navigation,
              title: 'Navigasi Antar Halaman Standar',
              subtitle: 'Menggunakan BottomNavigationBar dan Navigator.push (MaterialPageRoute).',
            ),
            _FeatureTile(
              icon: Icons.save,
              title: 'Penyimpanan Lokal (SharedPreferences)',
              subtitle: 'Menyimpan daftar buku favorit dan preferensi ukuran font secara offline.',
            ),
            _FeatureTile(
              icon: Icons.format_size,
              title: 'Pengatur Ukuran Font Membaca',
              subtitle: 'Fitur aksesibilitas ukuran font teks buku (A- / A+) dengan state management.',
            ),

            const SizedBox(height: 24),

            // Versi Aplikasi
            Center(
              child: Column(
                children: [
                  Text(
                    'Literava v1.0 — Versi Tugas Mahasiswa',
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Dibuat dengan Flutter & Dart',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x22D8D0C8)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.manrope(
                    fontSize: 11,
                    color: AppColors.onSurfaceVariant,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
