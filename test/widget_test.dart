import 'package:flutter_test/flutter_test.dart';
import 'package:tradeloop/main.dart';

void main() {
  testWidgets('TradeLoop smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TradeLoopApp());
    expect(find.byType(TradeLoopApp), findsOneWidget);
  });
}
