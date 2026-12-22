import 'package:flutter_test/flutter_test.dart';
import 'package:zolink/main.dart';

void main() {
  testWidgets('ZoLink home page renders', (tester) async {
    await tester.pumpWidget(const ZoLinkApp());

    expect(find.text('ZoLink'), findsOneWidget);
    expect(find.text('Welcome to ZoLink'), findsOneWidget);
  });
}
