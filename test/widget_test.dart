import 'package:app_remake/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Material 3 gallery loads', (WidgetTester tester) async {
    await tester.pumpWidget(const AppRemake());
    expect(find.text('Material 3 Gallery'), findsOneWidget);
  });
}
