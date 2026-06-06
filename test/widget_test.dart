import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:styleai/app.dart';

void main() {
  testWidgets('StyleAI onboarding flow renders', (WidgetTester tester) async {
    await tester.pumpWidget(const StyleAiApp());

    await tester.pump();

    expect(find.text('StyleAI'), findsOneWidget);
    expect(find.text("L'ART DE L'INTELLIGENCE"), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    expect(find.text('Redefine Your Look'), findsOneWidget);
    expect(find.text('BEGIN EXPERIENCE'), findsOneWidget);

    await tester.tap(find.text('BEGIN EXPERIENCE'));
    await tester.pumpAndSettle();

    expect(find.text('Create With AI Precision'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);

    await tester.tap(find.text('BEGIN EXPERIENCE'));
    await tester.pumpAndSettle();

    expect(find.text('Your Virtual Wardrobe'), findsOneWidget);
    expect(find.text('Midnight Silk Gown'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(500, 0), 900);
    await tester.pumpAndSettle();

    expect(find.text('Pearl Satin Suit'), findsOneWidget);

    await tester.tap(find.text('TRY ON SELECTED LOOK'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Email'), findsOneWidget);

    await tester.tap(find.text('Continue with Email'));
    await tester.pumpAndSettle();

    expect(find.text('Reimagine your\nwardrobe with AI'), findsOneWidget);
    expect(find.text('QUICK ACTIONS'), findsOneWidget);
    expect(find.text('FEATURED STYLES'), findsOneWidget);
    expect(find.text('COMMUNITY FAVORITES'), findsOneWidget);

    await tester.tap(find.text('Upload\nPhoto'));
    await tester.pumpAndSettle();

    expect(find.text('Upload Reference'), findsOneWidget);
    expect(find.text('FACE DETECTION ACTIVE'), findsOneWidget);
    expect(find.text('Upload Guidelines'), findsOneWidget);
    expect(find.text('AI Ready for Processing'), findsOneWidget);

    await tester.ensureVisible(find.text('AI Ready for Processing'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AI Ready for Processing'));
    await tester.pumpAndSettle();

    expect(find.text('Search hairstyle styles...'), findsOneWidget);
    expect(find.text('The Platinum Sculpt'), findsOneWidget);
    expect(find.text('Classic Bob'), findsOneWidget);
    expect(find.text('Style Preview'), findsOneWidget);

    await tester.tap(find.text('TRY THIS STYLE'));
    await tester.pumpAndSettle();

    expect(find.text('Professional Studio'), findsOneWidget);
    expect(find.text('Tech Executive'), findsOneWidget);
    expect(find.text('Senior Counsel'), findsOneWidget);
    expect(find.text('How it Works'), findsOneWidget);
  });
}
