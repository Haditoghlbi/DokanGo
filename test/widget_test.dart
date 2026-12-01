import 'package:flutter_test/flutter_test.dart';
import 'package:csci410l/app.dart';

void main() {
  testWidgets('DokanGo app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const DokanGoApp());

    expect(find.text('DokanGo'), findsOneWidget);
  });
}
