import 'package:mini_store_app/features/auth/domain/entities/user_entity.dart';
import 'package:mini_store_app/features/auth/domain/repositories/auth_repository.dart';

class LoginWithEmailUseCase {
  final AuthRepository repository;

  LoginWithEmailUseCase({required this.repository});

  Future<UserEntity> call(String email, String password) {
    return repository.loginWithEmail(email, password);
  }
}
