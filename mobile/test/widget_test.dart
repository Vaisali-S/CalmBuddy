import 'package:calmbuddy/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CalmBuddy paints and reaches onboarding', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: CalmBuddyApp()));

    expect(find.text('CalmBuddy'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Meet your CalmBuddy'), findsOneWidget);
  });
}
