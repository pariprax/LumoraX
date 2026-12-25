import 'package:lumorax/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Phase 0 skeleton lists the fake displays', (tester) async {
    await tester.pumpWidget(const LumoraXApp());
    await tester.pumpAndSettle();

    expect(find.text('Color LCD'), findsOneWidget);
    expect(find.text('R27qe Gen2'), findsOneWidget);
    expect(find.text('72%'), findsOneWidget);
    expect(find.text('45%'), findsOneWidget);
  });
}
