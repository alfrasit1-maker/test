/// مخطط البيانات للمستخدم (Domain Layer)
class UserEntity {
  final String id;
  final String email;
  final String? phone;
  final String? name;
  final String? token;

  const UserEntity({
    required this.id,
    required this.email,
    this.phone,
    this.name,
    this.token,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntity &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email &&
          phone == other.phone &&
          name == other.name &&
          token == other.token;

  @override
  int get hashCode =>
      id.hashCode ^
      email.hashCode ^
      phone.hashCode ^
      name.hashCode ^
      token.hashCode;
}
