/// Domain entity representing a user profile.
/// Supports Firestore serialization via toMap/fromMap.
class UserEntity {
  final String id;
  final String name;
  final String email;
  final int birthYear;
  final String? avatarUrl;
  final String memberSince;


  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.birthYear,
    this.avatarUrl,
    required this.memberSince,

  });

  UserEntity copyWith({
    String? name,
    String? email,
    int? birthYear,
    String? avatarUrl,

  }) {
    return UserEntity(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      birthYear: birthYear ?? this.birthYear,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      memberSince: memberSince,

    );
  }

  /// Serialize to Firestore-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'birthYear': birthYear,
      'avatarUrl': avatarUrl,
      'memberSince': memberSince,

    };
  }

  /// Deserialize from Firestore document.
  factory UserEntity.fromMap(String id, Map<String, dynamic> map) {
    return UserEntity(
      id: id,
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      birthYear: map['birthYear'] as int? ?? 2000,
      avatarUrl: map['avatarUrl'] as String?,
      memberSince: map['memberSince'] as String? ?? DateTime.now().year.toString(),

    );
  }
}
