// test/models/user_model_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dalil_app/models/user_model.dart';

void main() {
  group('UserModel', () {
    final now = Timestamp.fromDate(DateTime(2026, 4, 20));

    final map = {
      'uid': 'uid123',
      'name': 'أحمد بن علي',
      'phone': '+213600000000',
      'email': 'ahmed@example.com',
      'wilaya': 'الجزائر',
      'role': 'talib',
      'photoUrl': '',
      'createdAt': now,
      'language': 'ar',
    };

    test('fromMap deserializes all fields', () {
      final user = UserModel.fromMap(map);
      expect(user.uid, 'uid123');
      expect(user.name, 'أحمد بن علي');
      expect(user.phone, '+213600000000');
      expect(user.role, UserRole.talib);
      expect(user.wilaya, 'الجزائر');
      expect(user.language, 'ar');
    });

    test('toMap round-trips correctly', () {
      final user = UserModel.fromMap(map);
      final result = user.toMap();
      expect(result['uid'], 'uid123');
      expect(result['role'], 'talib');
      expect(result['createdAt'], now);
    });

    test('copyWith updates only specified fields', () {
      final user = UserModel.fromMap(map);
      final updated = user.copyWith(name: 'محمد');
      expect(updated.name, 'محمد');
      expect(updated.uid, 'uid123');
    });

    test('role enum maps murshid string', () {
      final murshidMap = {...map, 'role': 'murshid'};
      final user = UserModel.fromMap(murshidMap);
      expect(user.role, UserRole.murshid);
    });
  });
}
