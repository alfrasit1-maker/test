/// ثوابت التطبيق الأساسية
class AppConstants {
  AppConstants._();

  // Auth Constants
  static const String authTokenKey = 'auth_token';
  static const String isLoggedInKey = 'is_logged_in';
  static const String userEmailKey = 'user_email';
  static const String userPhoneKey = 'user_phone';
  static const String otpVerificationCode = '0000';

  // API Endpoints (للاستخدام المستقبلي)
  static const String baseApiUrl = 'https://api.example.com';
  static const String productsEndpoint = '/products';
  static const String loginEndpoint = '/auth/login';

  // App Settings
  static const String appName = 'MiniStore';
  static const String appVersion = '1.0.0';
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 15);
  static const Duration splashDuration = Duration(seconds: 2);
}

/// دول مدعومة
class Country {
  final String code;
  final String name;
  final String phonePrefix;

  const Country({
    required this.code,
    required this.name,
    required this.phonePrefix,
  });
}

class AppCountries {
  AppCountries._();

  static const List<Country> countries = [
    Country(code: 'SA', name: 'السعودية', phonePrefix: '+966'),
    Country(code: 'AE', name: 'الإمارات', phonePrefix: '+971'),
    Country(code: 'EG', name: 'مصر', phonePrefix: '+20'),
    Country(code: 'KW', name: 'الكويت', phonePrefix: '+965'),
    Country(code: 'QA', name: 'قطر', phonePrefix: '+974'),
  ];

  static Country getCountryByCode(String code) {
    return countries.firstWhere(
      (c) => c.code == code,
      orElse: () => countries.first,
    );
  }

  static Country getDefaultCountry() => countries.first;
}
