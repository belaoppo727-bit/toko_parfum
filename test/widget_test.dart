import 'package:flutter_test/flutter_test.dart';
import 'package:toko_parfum/main.dart';

void main() {
  testWidgets('Toko Parfum app test', (WidgetTester tester) async {
    await tester.pumpWidget(const TokoParfumApp());

    expect(find.text('TOKO PARFUM'), findsOneWidget);
  });
}