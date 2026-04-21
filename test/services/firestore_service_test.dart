import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dalil_app/models/user_model.dart';
import 'package:dalil_app/services/firestore_service.dart';

void main() {
  group('FirestoreService', () {
    late FakeFirebaseFirestore fakeFirestore;
    late FirestoreService service;

    setUp(() {
      fakeFirestore = FakeFirebaseFirestore();
      service = FirestoreService(firestore: fakeFirestore);
    });

    final testUser = UserModel(
      uid: 'uid123',
      name: 'أحمد',
      phone: '+213600000000',
      email: '',
      wilaya: 'الجزائر',
      role: UserRole.talib,
      photoUrl: '',
      createdAt: Timestamp.fromDate(DateTime(2026, 4, 20)),
      language: 'ar',
    );

    test('createUser writes to /users/{uid}', () async {
      await service.createUser(testUser);
      final doc = await fakeFirestore.collection('users').doc('uid123').get();
      expect(doc.exists, isTrue);
      expect(doc.data()?['name'], 'أحمد');
    });

    test('getUser returns correct UserModel', () async {
      await service.createUser(testUser);
      final result = await service.getUser('uid123');
      expect(result, isNotNull);
      expect(result!.uid, 'uid123');
      expect(result.role, UserRole.talib);
    });

    test('getUser returns null for unknown uid', () async {
      final result = await service.getUser('nonexistent');
      expect(result, isNull);
    });

    test('userStream emits updated user after write', () async {
      await service.createUser(testUser);
      final stream = service.userStream('uid123');
      final first = await stream.first;
      expect(first?.name, 'أحمد');
    });

    test('userExists returns false before creation', () async {
      expect(await service.userExists('uid123'), isFalse);
    });

    test('userExists returns true after creation', () async {
      await service.createUser(testUser);
      expect(await service.userExists('uid123'), isTrue);
    });
  });
}
