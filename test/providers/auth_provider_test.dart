import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:dalil_app/providers/auth_provider.dart';
import 'package:dalil_app/services/auth_service.dart';

void main() {
  group('authStateProvider', () {
    test('emits null when signed out', () async {
      final mockAuth = MockFirebaseAuth(signedIn: false);
      final authService = AuthService(auth: mockAuth);

      final container = ProviderContainer(
        overrides: [
          authServiceProvider.overrideWithValue(authService),
        ],
      );
      addTearDown(container.dispose);

      // Listen as an AsyncValue stream to get the first emitted value
      final first = await container.read(authStateProvider.future);
      expect(first, isNull);
    });

    test('emits user when signed in', () async {
      final mockAuth = MockFirebaseAuth(signedIn: true);
      final authService = AuthService(auth: mockAuth);

      final container = ProviderContainer(
        overrides: [
          authServiceProvider.overrideWithValue(authService),
        ],
      );
      addTearDown(container.dispose);

      final value = await container.read(authStateProvider.future);
      expect(value, isNotNull);
    });
  });
}
