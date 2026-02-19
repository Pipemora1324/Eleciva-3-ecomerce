import 'package:flutter_test/flutter_test.dart';
import 'package:taller_ecomerce/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TechStoreApp());
    expect(find.text('Tienda Tecnológica'), findsOneWidget);
  });
}