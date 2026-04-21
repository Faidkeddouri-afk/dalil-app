import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { talib, murshid }

class UserModel {
  final String uid;
  final String name;
  final String phone;
  final String email;
  final String wilaya;
  final UserRole role;
  final String photoUrl;
  final Timestamp createdAt;
  final String language;

  const UserModel({
    required this.uid,
    required this.name,
    required this.phone,
    required this.email,
    required this.wilaya,
    required this.role,
    required this.photoUrl,
    required this.createdAt,
    required this.language,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        uid: map['uid'] as String,
        name: map['name'] as String,
        phone: map['phone'] as String,
        email: (map['email'] as String?) ?? '',
        wilaya: map['wilaya'] as String,
        role: map['role'] == 'murshid' ? UserRole.murshid : UserRole.talib,
        photoUrl: (map['photoUrl'] as String?) ?? '',
        createdAt: map['createdAt'] as Timestamp,
        language: (map['language'] as String?) ?? 'ar',
      );

  factory UserModel.fromFirestore(DocumentSnapshot doc) =>
      UserModel.fromMap(doc.data() as Map<String, dynamic>);

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'name': name,
        'phone': phone,
        'email': email,
        'wilaya': wilaya,
        'role': role == UserRole.murshid ? 'murshid' : 'talib',
        'photoUrl': photoUrl,
        'createdAt': createdAt,
        'language': language,
      };

  UserModel copyWith({
    String? uid,
    String? name,
    String? phone,
    String? email,
    String? wilaya,
    UserRole? role,
    String? photoUrl,
    Timestamp? createdAt,
    String? language,
  }) =>
      UserModel(
        uid: uid ?? this.uid,
        name: name ?? this.name,
        phone: phone ?? this.phone,
        email: email ?? this.email,
        wilaya: wilaya ?? this.wilaya,
        role: role ?? this.role,
        photoUrl: photoUrl ?? this.photoUrl,
        createdAt: createdAt ?? this.createdAt,
        language: language ?? this.language,
      );
}
