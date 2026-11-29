import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_sandbox/main.dart';

void main() {
  testWidgets('renders adaptive gallery cards', (tester) async {
    await tester.pumpWidget(const UiSandboxApp());
    expect(find.text('Adaptive Surface Gallery'), findsOneWidget);
    expect(find.text('Frame Budget Stability'), findsOneWidget);
  });
}
