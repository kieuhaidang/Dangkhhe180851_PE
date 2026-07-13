class UserModel {
  final int id;
  final String fullName;
  final String email;
  final String avatar;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.avatar,
  });

  UserModel copyWith({
    int? id,
    String? fullName,
    String? email,
    String? avatar,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
    );
  }

  Map<String, Object?> toMap() {
    return <String, Object?>{
      'id': id,
      'fullName': fullName,
      'email': email,
      'avatar': avatar,
    };
  }

  factory UserModel.fromMap(Map<String, Object?> map) {
    return UserModel(
      id: map['id']! as int,
      fullName: map['fullName']! as String,
      email: map['email']! as String,
      avatar: map['avatar']! as String,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserModel &&
        other.id == id &&
        other.fullName == fullName &&
        other.email == email &&
        other.avatar == avatar;
  }

  @override
  int get hashCode => Object.hash(id, fullName, email, avatar);
}
