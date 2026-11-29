import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/book.dart';
import '../providers/library_provider.dart';

class BookReadingScreen extends StatefulWidget {
  final Book book;

  const BookReadingScreen({super.key, required this.book});

  @override
  State<BookReadingScreen> createState() => _BookReadingScreenState();
}

class _BookReadingScreenState extends State<BookReadingScreen> {
  int _selectedChapterIndex = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LibraryProvider>();
    final chapters = widget.book.chapters;
    final currentChapter = chapters.isNotEmpty
        ? chapters[_selectedChapterIndex.clamp(0, chapters.length - 1)]
        : null;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F0), // Warna kertas baca hangat
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3EDE2),
        elevation: 0,
        title: Text(
          widget.book.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.ebGaramond(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2C1E14),
          ),
        ),
        actions: [
          // Tombol perkecil font
          IconButton(
            tooltip: 'Kecilkan Teks',
            icon: const Icon(Icons.text_decrease, color: Color(0xFF2C1E14)),
            onPressed: provider.decreaseFontSize,
          ),
          // Indikator ukuran font
          Center(
            child: Text(
              '${provider.fontSize.toInt()}pt',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2C1E14),
              ),
            ),
          ),
          // Tombol perbesar font
          IconButton(
            tooltip: 'Besarkan Teks',
            icon: const Icon(Icons.text_increase, color: Color(0xFF2C1E14)),
            onPressed: provider.increaseFontSize,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Pilihan Bab (jika lebih dari 1 bab)
            if (chapters.length > 1)
              Container(
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFFF3EDE2),
                  border: Border(
                    bottom: BorderSide(color: Color(0x33B29E85), width: 1),
                  ),
                ),
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  scrollDirection: Axis.horizontal,
                  itemCount: chapters.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = index == _selectedChapterIndex;
                    return InkWell(
                      onTap: () => setState(() => _selectedChapterIndex = index),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : const Color(0x44B29E85),
                          ),
                        ),
                        child: Text(
                          chapters[index].chapterNumber,
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            color: isSelected ? Colors.white : const Color(0xFF2C1E14),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

            // Konten Teks Bacaan
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
                child: currentChapter == null
                    ? Center(
                        child: Text(
                          widget.book.description,
                          style: GoogleFonts.ebGaramond(
                            fontSize: provider.fontSize,
                            color: const Color(0xFF2C1E14),
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Judul Bab
                          Text(
                            currentChapter.title,
                            style: GoogleFonts.ebGaramond(
                              fontSize: provider.fontSize + 6,
                              fontWeight: FontWeight.bold,
                              height: 1.25,
                              color: const Color(0xFF2C1E14),
                            ),
                          ),
                          if (currentChapter.subtitle.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              currentChapter.subtitle,
                              style: GoogleFonts.ebGaramond(
                                fontSize: provider.fontSize,
                                fontStyle: FontStyle.italic,
                                color: const Color(0xFF6B5848),
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          const Divider(color: Color(0x33B29E85), thickness: 1),
                          const SizedBox(height: 16),

                          // Teks Paragraf Asli
                          Text(
                            currentChapter.content,
                            textAlign: TextAlign.justify,
                            style: GoogleFonts.ebGaramond(
                              fontSize: provider.fontSize,
                              height: 1.8,
                              color: const Color(0xFF2C1E14),
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Akhir Bab
                          Center(
                            child: Column(
                              children: [
                                const Icon(Icons.all_inclusive,
                                    size: 20, color: Color(0xFFB29E85)),
                                const SizedBox(height: 6),
                                Text(
                                  'Akhir dari ${currentChapter.chapterNumber}',
                                  style: GoogleFonts.ebGaramond(
                                    fontSize: 13,
                                    fontStyle: FontStyle.italic,
                                    color: const Color(0xFF6B5848),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
