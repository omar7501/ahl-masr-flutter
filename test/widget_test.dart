import 'package:flutter_test/flutter_test.dart';
import 'package:ahl_masr_flutter/main.dart';

void main() {
  testWidgets('app boots and shows the title', (WidgetTester tester) async {
    await tester.pumpWidget(const AhlMasrApp());
    await tester.pump();
    expect(find.textContaining('Ahl Masr'), findsWidgets);
  });
}
