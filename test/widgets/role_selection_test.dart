import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:dalil_app/core/theme/app_theme.dart';
import 'package:dalil_app/features/onboarding/role_selection_screen.dart';

Widget _wrap(Widget child) => ProviderScope(
      child: MaterialApp.router(
        theme: AppTheme.darkTheme,
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, __) => child,
            ),
            GoRoute(path: '/auth/sign-up', builder: (_, __) => const Scaffold()),
            GoRoute(path: '/auth/sign-in', builder: (_, __) => const Scaffold()),
          ],
        ),
      ),
    );

void main() {
  testWidgets('renders Talib and Murshid role tiles', (tester) async {
    await tester.pumpWidget(_wrap(const RoleSelectionScreen()));
    await tester.pumpAndSettle();
    expect(find.text('طالب'), findsOneWidget);
    expect(find.text('مرشد'), findsOneWidget);
  });

  testWidgets('Talib tile is selectable', (tester) async {
    await tester.pumpWidget(_wrap(const RoleSelectionScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('طالب'));
    await tester.pumpAndSettle();
    expect(find.byType(RoleSelectionScreen), findsOneWidget);
  });
}
