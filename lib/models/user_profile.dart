class UserProfile {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;

  const UserProfile({
    required this.uid,
    this.email,
    this.displayName,
    this.photoUrl,
  });

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'photoUrl': photoUrl,
  };

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] as String,
      email: map['email'] as String?,
      displayName: map['displayName'] as String?,
      photoUrl: map['photoUrl'] as String?,
    );
  }
}
