import 'package:flutter_test/flutter_test.dart';
import 'package:color_mixer/main.dart';

void main() {
  testWidgets('ColorMixer app loads and displays correctly', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const ColorMixer());

    // Verify the app bar title is displayed
    expect(find.text('RGB Color Mixer'), findsOneWidget);

    // Verify that RGB text appears (this confirms the color circle is working)
    expect(find.textContaining('RGB('), findsOneWidget);

    // Verify all three color labels are present
    expect(find.text('Red'), findsOneWidget);
    expect(find.text('Green'), findsOneWidget);
    expect(find.text('Blue'), findsOneWidget);

    // Verify numbers appear (slider values)
    expect(find.text('128'), findsWidgets);
  });
}
