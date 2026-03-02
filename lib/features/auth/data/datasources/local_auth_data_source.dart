import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mini_store_app/core/constants/app_constants.dart';
import 'package:mini_store_app/core/error/failures.dart';
import 'package:mini_store_app/features/auth/data/models/user_model.dart';

abstract class LocalAuthDataSource {
  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearUser();
  Future<bool> get isLoggedIn;
}

class LocalAuthDataSourceImpl implements LocalAuthDataSource {
  final SharedPreferences sharedPreferences;

  LocalAuthDataSourceImpl({required this.sharedPreferences});

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final jsonString = sharedPreferences.getString('cached_user');
      if (jsonString != null) {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return UserModel.fromJson(json);
      }
      return null;
    } catch (e) {
      throw LocalFailure('فشل تحميل بيانات المستخدم: $e');
    }
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      final jsonString = jsonEncode(user.toJson());
      await sharedPreferences.setString('cached_user', jsonString);
      await sharedPreferences.setBool(AppConstants.isLoggedInKey, true);
    } catch (e) {
      throw LocalFailure('فشل حفظ بيانات المستخدم: $e');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await sharedPreferences.remove('cached_user');
      await sharedPreferences.setBool(AppConstants.isLoggedInKey, false);
    } catch (e) {
      throw LocalFailure('فشل مسح بيانات المستخدم: $e');
    }
  }

  @override
  Future<bool> get isLoggedIn async {
    return sharedPreferences.getBool(AppConstants.isLoggedInKey) ?? false;
  }
}
