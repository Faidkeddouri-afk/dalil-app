import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:dalil_app/core/theme/app_theme.dart';
import 'package:dalil_app/features/auth/sign_up_screen.dart';
import 'package:dalil_app/providers/auth_provider.dart';
import 'package:dalil_app/services/auth_service.dart';

Widget _wrap() => ProviderScope(
      overrides: [
        authServiceProvider.overrideWithValue(
          AuthService(auth: MockFirebaseAuth(signedIn: false)),
        ),
      ],
      child: MaterialApp.router(
        theme: AppTheme.darkTheme,
        routerConfig: GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, state) => const SignUpScreen(role: 'talib')),
            GoRoute(path: '/auth/verify', builder: (_, __) => const Scaffold()),
          ],
        ),
      ),
    );

void main() {
  testWidgets('renders name, phone, wilaya fields', (tester) async {
    await tester.pumpWidget(_wrap());
    await tester.pumpAndSettle();
    expect(find.text('الاسم الكامل'), findsOneWidget);
    expect(find.text('رقم الهاتف'), findsOneWidget);
    expect(find.text('الولاية'), findsOneWidget);
  });

  testWidgets('shows validation error for empty name', (tester) async {
    await tester.pumpWidget(_wrap());
    await tester.pumpAndSettle();
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
    expect(find.text('الاسم مطلوب (حرفان على الأقل)'), findsOneWidget);
  });

  testWidgets('shows phone validation error for invalid number', (tester) async {
    await tester.pumpWidget(_wrap());
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('phone_field')), '+33600000000');
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
    expect(find.text('أدخل رقم هاتف جزائري صحيح (+213)'), findsOneWidget);
  });
}
