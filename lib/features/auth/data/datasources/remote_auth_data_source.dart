import 'package:mini_store_app/core/constants/app_constants.dart';
import 'package:mini_store_app/core/error/failures.dart';
import 'package:mini_store_app/features/auth/data/models/user_model.dart';

abstract class RemoteAuthDataSource {
  Future<UserModel> loginWithEmail(String email, String password);
  Future<String> sendOtp(String phoneNumber);
  Future<UserModel> verifyOtp(String phoneNumber, String otp);
}

class RemoteAuthDataSourceImpl implements RemoteAuthDataSource {
  RemoteAuthDataSourceImpl();

  /// Mock: محاكاة تسجيل دخول بالبريد الإلكتروني
  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    try {
      // محاكاة تأخير الشبكة
      await Future.delayed(const Duration(seconds: 1));

      // التحقق البسيط
      if (email.isEmpty || password.isEmpty) {
        throw ValidationFailure('البريد أو كلمة المرور فارغة');
      }

      // Mock Response
      return UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: email.split('@').first,
        token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
      );
    } catch (e) {
      throw ServerFailure('فشل تسجيل الدخول: $e');
    }
  }

  /// Mock: محاكاة إرسال OTP
  @override
  Future<String> sendOtp(String phoneNumber) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (phoneNumber.isEmpty) {
        throw ValidationFailure('رقم الهاتف فارغ');
      }

      // Mock: إرجاع الكود الثابت
      return AppConstants.otpVerificationCode;
    } catch (e) {
      throw ServerFailure('فشل إرسال الكود: $e');
    }
  }

  /// Mock: محاكاة التحقق من OTP
  @override
  Future<UserModel> verifyOtp(String phoneNumber, String otp) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      // التحقق من الكود الثابت
      if (otp != AppConstants.otpVerificationCode) {
        throw ValidationFailure('الكود غير صحيح');
      }

      // Mock Response
      return UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        phone: phoneNumber,
        name: 'مستخدم $phoneNumber',
        token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
      );
    } catch (e) {
      throw ServerFailure('فشل التحقق من الكود: $e');
    }
  }
}
