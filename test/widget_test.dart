import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_final/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ServiceMarketplaceApp());

    // Verify that we are on the login screen.
    expect(find.text('Iniciar Sesión'), findsOneWidget);
  });
}
