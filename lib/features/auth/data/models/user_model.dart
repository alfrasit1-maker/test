import 'package:mini_store_app/features/auth/domain/entities/user_entity.dart';

/// نموذج المستخدم (Data Layer) - يحول من JSON إلى Entity
class UserModel extends UserEntity {
  const UserModel({
    required String id,
    required String email,
    String? phone,
    String? name,
    String? token,
  }) : super(
    id: id,
    email: email,
    phone: phone,
    name: name,
    token: token,
  );

  /// تحويل من JSON إلى Model
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String?,
      name: json['name'] as String?,
      token: json['token'] as String?,
    );
  }

  /// تحويل من Model إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'name': name,
      'token': token,
    };
  }

  /// إنشاء نسخة جديدة مع تعديلات
  UserModel copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    String? token,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      token: token ?? this.token,
    );
  }
}
