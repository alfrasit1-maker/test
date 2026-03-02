/// الفئة الأساسية للأخطاء
abstract class Failure {
  final String message;

  Failure(this.message);

  @override
  String toString() => message;
}

/// خطأ في الخادم
class ServerFailure extends Failure {
  ServerFailure(String message) : super(message);
}

/// خطأ في الشبكة
class NetworkFailure extends Failure {
  NetworkFailure(String message) : super(message);
}

/// خطأ في البيانات المحلية
class LocalFailure extends Failure {
  LocalFailure(String message) : super(message);
}

/// خطأ في المدخلات
class ValidationFailure extends Failure {
  ValidationFailure(String message) : super(message);
}

/// خطأ عام
class GeneralFailure extends Failure {
  GeneralFailure(String message) : super(message);
}
