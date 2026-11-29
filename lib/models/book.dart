import 'book_chapter.dart';

class Book {
  final String id;
  final String title;
  final String subtitle;
  final String author;
  final String year;
  final String category;
  final int pages;
  final double rating;
  final String coverImageUrl;
  final String description;
  final List<BookChapter> chapters;

  // Metadata tambahan
  final String callNumber;
  final String deweyCode;
  final String laneId;
  final String laneName;
  final int shelfTier;
  final String curatorNotes;
  final String excerptBook;
  final String excerptTitle;
  final String excerptText;
  final double spineWidth;
  final double spineHeight;
  final int spineColor1;
  final int spineColor2;
  final int ribbonColor;
  final String bindingFormat;
  final String paperType;
  final String pdfSize;

  const Book({
    required this.id,
    required this.title,
    this.subtitle = '',
    required this.author,
    required this.year,
    required this.category,
    required this.pages,
    required this.rating,
    required this.coverImageUrl,
    required this.description,
    required this.chapters,
    this.callNumber = '',
    this.deweyCode = '',
    this.laneId = 'lane_1',
    this.laneName = 'Koleksi Umum',
    this.shelfTier = 1,
    this.curatorNotes = '',
    this.excerptBook = '',
    this.excerptTitle = '',
    this.excerptText = '',
    this.spineWidth = 40.0,
    this.spineHeight = 200.0,
    this.spineColor1 = 0xFF3E2723,
    this.spineColor2 = 0xFF1B0000,
    this.ribbonColor = 0xFFD4AF37,
    this.bindingFormat = 'Hardcover Standar',
    this.paperType = 'Bookpaper Warm',
    this.pdfSize = '10 MB',
  });
}
