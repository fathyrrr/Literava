import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:literava/main.dart';
import 'package:literava/providers/library_provider.dart';
import 'package:literava/screens/main_screen.dart';
import 'package:literava/services/storage_service.dart';

void main() {
  testWidgets('Literava smoke test - app launches and renders Katalog',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => LibraryProvider(storageService),
          ),
        ],
        child: const LiteravaApp(home: MainScreen()),
      ),
    );

    await tester.pump(const Duration(milliseconds: 300));

    // Verify app title and navigation items
    expect(find.text('LITERAVA'), findsOneWidget);
    expect(find.text('Katalog'), findsOneWidget);
    expect(find.text('Favorit'), findsOneWidget);
    expect(find.text('Rak Saya'), findsOneWidget);
  });
}
