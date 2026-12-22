import 'package:flutter_test/flutter_test.dart';
import 'package:zolink/main.dart';

void main() {
  testWidgets('ZoLink Telegram-style chat home renders', (tester) async {
    await tester.pumpWidget(const ZoLinkApp());

    expect(find.text('ZoLink'), findsOneWidget);
    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Safi Ahmad'), findsOneWidget);
    expect(find.text('Family Group'), findsOneWidget);
  });
}
