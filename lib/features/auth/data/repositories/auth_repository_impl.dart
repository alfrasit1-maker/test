import 'package:mini_store_app/core/error/failures.dart';
import 'package:mini_store_app/features/auth/data/datasources/local_auth_data_source.dart';
import 'package:mini_store_app/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:mini_store_app/features/auth/domain/entities/user_entity.dart';
import 'package:mini_store_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final RemoteAuthDataSource remoteDataSource;
  final LocalAuthDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity?> getCachedUser() async {
    try {
      return await localDataSource.getCachedUser();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<UserEntity> loginWithEmail(String email, String password) async {
    try {
      final userModel = await remoteDataSource.loginWithEmail(email, password);
      await localDataSource.cacheUser(userModel);
      return userModel;
    } on Failure {
      rethrow;
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }

  @override
  Future<String> sendOtp(String phoneNumber) async {
    try {
      return await remoteDataSource.sendOtp(phoneNumber);
    } on Failure {
      rethrow;
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }

  @override
  Future<UserEntity> verifyOtp(String phoneNumber, String otp) async {
    try {
      final userModel = await remoteDataSource.verifyOtp(phoneNumber, otp);
      await localDataSource.cacheUser(userModel);
      return userModel;
    } on Failure {
      rethrow;
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await localDataSource.clearUser();
    } catch (e) {
      throw LocalFailure('فشل تسجيل الخروج: $e');
    }
  }

  @override
  Future<bool> get isLoggedIn => localDataSource.isLoggedIn;
}
