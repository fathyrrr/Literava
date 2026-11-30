import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:literava/main.dart';
import 'package:literava/providers/library_provider.dart';
import 'package:literava/screens/splash_screen.dart';
import 'package:literava/services/storage_service.dart';

void main() {
  testWidgets('SplashScreen displays branding and navigates to MainScreen',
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
        child: const LiteravaApp(
          home: SplashScreen(duration: Duration(milliseconds: 500)),
        ),
      ),
    );

    // Initial state: Splash Screen is visible
    expect(find.text('LITERAVA'), findsOneWidget);
    expect(find.text('VIRTUAL LIBRARY SANCTUM'), findsOneWidget);
    expect(find.text('Menyiapkan rak bacaan...'), findsOneWidget);

    // Advance timer past splash duration
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    // Now on MainScreen
    expect(find.text('Katalog'), findsOneWidget);
    expect(find.text('Favorit'), findsOneWidget);
    expect(find.text('Rak Saya'), findsOneWidget);
  });
}
