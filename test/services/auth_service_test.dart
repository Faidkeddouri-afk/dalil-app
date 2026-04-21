import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:dalil_app/services/auth_service.dart';

class _MockGoogleSignIn extends GoogleSignIn {
  @override
  Future<GoogleSignInAccount?> signOut() async => null;
}

void main() {
  group('AuthService', () {
    late MockFirebaseAuth mockAuth;
    late AuthService authService;

    setUp(() {
      mockAuth = MockFirebaseAuth(signedIn: false);
      authService = AuthService(auth: mockAuth, googleSignIn: _MockGoogleSignIn());
    });

    test('currentUser returns null when signed out', () {
      expect(authService.currentUser, isNull);
    });

    test('currentUserId returns null when signed out', () {
      expect(authService.currentUserId, isNull);
    });

    test('isSignedIn returns false when signed out', () {
      expect(authService.isSignedIn, isFalse);
    });

    test('authStateChanges stream emits null when signed out', () async {
      expect(await authService.authStateChanges.first, isNull);
    });

    test('signOut completes without error', () async {
      final signedInAuth = MockFirebaseAuth(signedIn: true);
      final signedInService = AuthService(auth: signedInAuth, googleSignIn: _MockGoogleSignIn());
      await expectLater(signedInService.signOut(), completes);
    });

    test('isSignedIn returns true when signed in', () {
      final signedInAuth = MockFirebaseAuth(signedIn: true);
      final signedInService = AuthService(auth: signedInAuth, googleSignIn: _MockGoogleSignIn());
      expect(signedInService.isSignedIn, isTrue);
    });
  });
}
