import 'package:flutter_test/flutter_test.dart';
import 'package:nova_pulse/main.dart';

void main() {
  testWidgets('Nova Pulse App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NovaPulseApp());
    expect(find.text('NOVA PULSE'), findsOneWidget);
  });
}
