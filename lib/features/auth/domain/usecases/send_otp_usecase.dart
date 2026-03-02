import 'package:mini_store_app/features/auth/domain/repositories/auth_repository.dart';

class SendOtpUseCase {
  final AuthRepository repository;

  SendOtpUseCase({required this.repository});

  Future<String> call(String phoneNumber) {
    return repository.sendOtp(phoneNumber);
  }
}
