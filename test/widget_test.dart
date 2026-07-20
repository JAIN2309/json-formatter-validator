import 'package:flutter_test/flutter_test.dart';
import 'package:json_formatter_validator_app/main.dart';

void main() {
  testWidgets('JSON Formatter & Validator initial state test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const JsonFormatterApp());

    // Verify that the title is rendered
    expect(find.text('JSON FORMATTER & VALIDATOR'), findsOneWidget);

    // Verify that the toolbars options are rendered
    expect(find.text('Format'), findsOneWidget);
    expect(find.text('Minify'), findsOneWidget);
    expect(find.text('Sample JSON'), findsOneWidget);
    expect(find.text('Clear'), findsOneWidget);
    expect(find.text('Copy Output'), findsOneWidget);

    // Verify the initial helper banner is shown
    expect(
      find.text('Enter JSON in the left panel and click Format or Minify to validate and format.'),
      findsOneWidget,
    );

    // Verify editors are rendered
    expect(find.text('INPUT JSON'), findsOneWidget);
    expect(find.text('FORMATTED OUTPUT'), findsOneWidget);
  });
}
