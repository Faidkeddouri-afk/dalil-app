import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dalil_app/core/theme/app_theme.dart';
import 'package:dalil_app/widgets/dalil_button.dart';

Widget _wrap(Widget child) => MaterialApp(
      theme: AppTheme.darkTheme,
      home: Scaffold(body: child),
    );

void main() {
  group('DalilButton', () {
    testWidgets('primary variant renders label', (tester) async {
      await tester.pumpWidget(_wrap(
        DalilButton(label: 'احجز جلسة', onPressed: () {}),
      ));
      expect(find.text('احجز جلسة'), findsOneWidget);
    });

    testWidgets('calls onPressed when tapped', (tester) async {
      var tapped = false;
      await tester.pumpWidget(_wrap(
        DalilButton(label: 'ابحث', onPressed: () => tapped = true),
      ));
      await tester.tap(find.byType(DalilButton));
      expect(tapped, isTrue);
    });

    testWidgets('shows loading indicator when isLoading is true', (tester) async {
      await tester.pumpWidget(_wrap(
        DalilButton(label: 'ابحث', onPressed: () {}, isLoading: true),
      ));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('ابحث'), findsNothing);
    });

    testWidgets('secondary variant uses outlined style', (tester) async {
      await tester.pumpWidget(_wrap(
        DalilButton.secondary(label: 'إلغاء', onPressed: () {}),
      ));
      expect(find.byType(OutlinedButton), findsOneWidget);
    });

    testWidgets('disabled when onPressed is null', (tester) async {
      await tester.pumpWidget(_wrap(
        const DalilButton(label: 'ابحث', onPressed: null),
      ));
      final btn = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(btn.onPressed, isNull);
    });
  });
}
