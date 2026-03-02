import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mini_store_app/features/auth/data/datasources/local_auth_data_source.dart';
import 'package:mini_store_app/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:mini_store_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mini_store_app/features/auth/domain/entities/user_entity.dart';
import 'package:mini_store_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:mini_store_app/features/auth/domain/usecases/login_with_email_usecase.dart';
import 'package:mini_store_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:mini_store_app/features/auth/domain/usecases/send_otp_usecase.dart';
import 'package:mini_store_app/features/auth/domain/usecases/verify_otp_usecase.dart';

/// Shared Preferences Provider
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return await SharedPreferences.getInstance();
});

/// Local Data Source Provider
final localAuthDataSourceProvider = Provider<LocalAuthDataSource>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider).when(
    data: (prefs) => prefs,
    loading: () => throw Exception('SharedPreferences not loaded'),
    error: (err, stack) => throw err,
  );
  return LocalAuthDataSourceImpl(sharedPreferences: prefs);
});

/// Remote Data Source Provider
final remoteAuthDataSourceProvider = Provider<RemoteAuthDataSource>((ref) {
  return RemoteAuthDataSourceImpl();
});

/// Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final localDataSource = ref.watch(localAuthDataSourceProvider);
  final remoteDataSource = ref.watch(remoteAuthDataSourceProvider);
  return AuthRepositoryImpl(
    localDataSource: localDataSource,
    remoteDataSource: remoteDataSource,
  );
});

/// Use Cases Providers
final loginWithEmailUseCaseProvider = Provider<LoginWithEmailUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginWithEmailUseCase(repository: repository);
});

final sendOtpUseCaseProvider = Provider<SendOtpUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return SendOtpUseCase(repository: repository);
});

final verifyOtpUseCaseProvider = Provider<VerifyOtpUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return VerifyOtpUseCase(repository: repository);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repository: repository);
});

/// Auth State Notifier
class AuthStateNotifier extends StateNotifier<AsyncValue<UserEntity?>> {
  final AuthRepository authRepository;

  AuthStateNotifier({required this.authRepository}) : super(const AsyncValue.loading()) {
    _init();
  }

  Future<void> _init() async {
    try {
      final cachedUser = await authRepository.getCachedUser();
      state = AsyncValue.data(cachedUser);
    } catch (err, stack) {
      state = AsyncValue.error(err, stack);
    }
  }

  Future<void> loginWithEmail(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final user = await authRepository.loginWithEmail(email, password);
      state = AsyncValue.data(user);
    } catch (err, stack) {
      state = AsyncValue.error(err, stack);
    }
  }

  Future<void> sendOtp(String phoneNumber) async {
    try {
      await authRepository.sendOtp(phoneNumber);
    } catch (err, stack) {
      state = AsyncValue.error(err, stack);
      rethrow;
    }
  }

  Future<void> verifyOtp(String phoneNumber, String otp) async {
    state = const AsyncValue.loading();
    try {
      final user = await authRepository.verifyOtp(phoneNumber, otp);
      state = AsyncValue.data(user);
    } catch (err, stack) {
      state = AsyncValue.error(err, stack);
    }
  }

  Future<void> logout() async {
    try {
      await authRepository.logout();
      state = const AsyncValue.data(null);
    } catch (err, stack) {
      state = AsyncValue.error(err, stack);
    }
  }
}

/// Auth State Provider
final authStateProvider = StateNotifierProvider<AuthStateNotifier, AsyncValue<UserEntity?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthStateNotifier(authRepository: repository);
});

/// IsLoggedIn Provider
final isLoggedInProvider = FutureProvider<bool>((ref) async {
  final authState = ref.watch(authStateProvider);
  return authState.whenData((user) => user != null).value ?? false;
});
