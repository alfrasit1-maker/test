import 'package:mini_store_app/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCachedUser();
  Future<UserEntity> loginWithEmail(String email, String password);
  Future<String> sendOtp(String phoneNumber);
  Future<UserEntity> verifyOtp(String phoneNumber, String otp);
  Future<void> logout();
  Future<bool> get isLoggedIn;
}
