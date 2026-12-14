import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:factory_app/main.dart';

void main() {
  testWidgets('initial results show 0.00', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Tip: 0.00'), findsOneWidget);
    expect(find.text('Total: 0.00'), findsOneWidget);
    expect(find.text('Per person: 0.00'), findsOneWidget);
  });

  testWidgets('bill 100 and 4 people give 15% tip and split results', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byKey(const Key('billField')), '100');
    await tester.pump();
    await tester.enterText(find.byKey(const Key('peopleField')), '4');
    await tester.pump();

    expect(find.text('Tip: 15.00'), findsOneWidget);
    expect(find.text('Total: 115.00'), findsOneWidget);
    expect(find.text('Per person: 28.75'), findsOneWidget);
  });

  testWidgets('selecting 20% in the dropdown updates the tip', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byKey(const Key('billField')), '100');
    await tester.pump();
    await tester.enterText(find.byKey(const Key('peopleField')), '4');
    await tester.pump();

    await tester.tap(find.byKey(const Key('tipDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('20%').last);
    await tester.pumpAndSettle();

    expect(find.text('Tip: 20.00'), findsOneWidget);
    expect(find.text('Total: 120.00'), findsOneWidget);
    expect(find.text('Per person: 30.00'), findsOneWidget);
  });

  testWidgets('non-numeric bill shows 0.00 for all results', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byKey(const Key('billField')), 'abc');
    await tester.pump();

    expect(find.text('Tip: 0.00'), findsOneWidget);
    expect(find.text('Total: 0.00'), findsOneWidget);
    expect(find.text('Per person: 0.00'), findsOneWidget);
  });
}
