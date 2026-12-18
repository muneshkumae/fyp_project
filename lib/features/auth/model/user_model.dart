/// Represents an authenticated ScamShield user.
///
/// Populated with mock UI data until Firebase Auth & Cloud Firestore are wired.
class UserModel {
  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.dateOfBirth,
    this.gender,
    this.scansCount = 128,
    this.reportsCount = 12,
    this.safeScore = 92,
  });

  final String uid;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? dateOfBirth;
  final String? gender;
  final int scansCount;
  final int reportsCount;
  final int safeScore;

  UserModel copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    int? scansCount,
    int? reportsCount,
    int? safeScore,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      scansCount: scansCount ?? this.scansCount,
      reportsCount: reportsCount ?? this.reportsCount,
      safeScore: safeScore ?? this.safeScore,
    );
  }

  /// Creates a [UserModel] from a Firestore document map.
  // TODO: Firebase Firestore - Use DocumentSnapshot<Map<String, dynamic>>
  // when reading from `users/{uid}` collection.
  factory UserModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return UserModel(
      uid: id ?? (map['uid'] as String? ?? ''),
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phoneNumber: map['phoneNumber'] as String?,
      dateOfBirth: map['dateOfBirth'] as String?,
      gender: map['gender'] as String?,
      scansCount: map['scansCount'] as int? ?? 0,
      reportsCount: map['reportsCount'] as int? ?? 0,
      safeScore: map['safeScore'] as int? ?? 100,
    );
  }

  /// Converts this [UserModel] to a map for saving in Cloud Firestore.
  // TODO: Firebase Firestore - Include `FieldValue.serverTimestamp()` for
  // createdAt/updatedAt when writing to Firestore.
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'scansCount': scansCount,
      'reportsCount': reportsCount,
      'safeScore': safeScore,
    };
  }
}
