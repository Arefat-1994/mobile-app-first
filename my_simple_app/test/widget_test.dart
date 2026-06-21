
import 'package:flutter_test/flutter_test.dart';
import 'package:my_simple_app/main.dart'; // Make sure this path matches your project

void main() {
  testWidgets('Text changes on button click', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(MyApp());

    // Verify initial text
    expect(find.text('Welcome To Haramaya University'), findsOneWidget);
    expect(find.text('Welcome'), findsNothing);

    // Tap the button
    await tester.tap(find.text('Click Me'));
    await tester.pump(); // Rebuild widget after state change

    // Verify text changed
    expect(find.text('Welcome To Haramaya University'), findsNothing);
    expect(find.text('Welcome'), findsOneWidget);
  });
}