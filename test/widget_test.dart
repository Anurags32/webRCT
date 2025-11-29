import 'package:web_rct/main.dart';
import 'package:flutter_test/flutter_test.dart';

// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Wait for initialization
    await tester.pumpAndSettle();

    // Verify that the app title is present
    expect(find.text('WebRTC Call'), findsOneWidget);

    // Verify that the signaling server URL text field is present
    expect(find.text('Signaling Server URL'), findsOneWidget);

    // Verify that the "Start Call" button is present initially
    expect(find.text('Start Call'), findsOneWidget);

    // Verify that the status text is "Not in Call"
    expect(find.text('Not in Call'), findsOneWidget);
  });
}
