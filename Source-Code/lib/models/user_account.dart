/// Represents a local Askora account or guest session stored offline.
class UserAccount {
  const UserAccount({
    required this.id,
    required this.fullName,
    required this.email,
    required this.passwordHash,
    required this.salt,
    required this.isGuest,
    required this.createdAtIso,
  });

  factory UserAccount.guest() {
    return UserAccount(
      id: 'guest',
      fullName: 'Guest User',
      email: '',
      passwordHash: '',
      salt: '',
      isGuest: true,
      createdAtIso: DateTime.now().toIso8601String(),
    );
  }

  factory UserAccount.fromMap(Map<String, dynamic> map) {
    return UserAccount(
      id: map['id'] as String? ?? '',
      fullName: map['fullName'] as String? ?? 'User',
      email: map['email'] as String? ?? '',
      passwordHash: map['passwordHash'] as String? ?? '',
      salt: map['salt'] as String? ?? '',
      isGuest: map['isGuest'] as bool? ?? false,
      createdAtIso: map['createdAtIso'] as String? ?? '',
    );
  }

  final String id;
  final String fullName;
  final String email;
  final String passwordHash;
  final String salt;
  final bool isGuest;
  final String createdAtIso;

  UserAccount copyWith({
    String? fullName,
    String? email,
  }) {
    return UserAccount(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      passwordHash: passwordHash,
      salt: salt,
      isGuest: isGuest,
      createdAtIso: createdAtIso,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'passwordHash': passwordHash,
      'salt': salt,
      'isGuest': isGuest,
      'createdAtIso': createdAtIso,
    };
  }
}
