import 'package:intl/intl.dart';

extension StringExtensions on String {
  /// تحقق من أن النص بريد إلكتروني صحيح
  bool get isValidEmail {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }

  /// تحقق من أن النص رقم صحيح
  bool get isValidPhone {
    final phoneRegex = RegExp(r'^\d{7,15}$');
    return phoneRegex.hasMatch(this.replaceAll(RegExp(r'[^\d]'), ''));
  }

  /// حول النص إلى اسم صحيح (بدء بحرف كبير)
  String get toProperCase {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  /// أزل المسافات الزائدة
  String get trimmed => trim();

  /// تحقق من أن النص رقم
  bool get isNumeric {
    return double.tryParse(this) != null;
  }
}

extension DateTimeExtensions on DateTime {
  /// صيغ التاريخ إلى نص عربي
  String toArabicDate() {
    final arabicFormatter = DateFormat('d MMMM yyyy', 'ar');
    return arabicFormatter.format(this);
  }

  /// صيغ الوقت إلى نص عربي
  String toArabicTime() {
    final timeFormatter = DateFormat('HH:mm', 'ar');
    return timeFormatter.format(this);
  }

  /// تحقق إذا كان التاريخ اليوم
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// تحقق إذا كان التاريخ أمس
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }
}

extension NumExtensions on num {
  /// صيغ الرقم كعملة
  String toFormattedPrice() {
    final formatter = NumberFormat.simpleCurrency(locale: 'ar_SA');
    return formatter.format(this);
  }

  /// صيغ الرقم بفاصلة الآلاف
  String toFormattedNumber() {
    final formatter = NumberFormat('#,##0.##', 'ar_SA');
    return formatter.format(this);
  }
}

extension ListExtensions<T> on List<T> {
  /// تحقق إذا كانت القائمة فارغة
  bool get isEmpty => length == 0;

  /// تحقق إذا كانت القائمة ليست فارغة
  bool get isNotEmpty => length > 0;

  /// احصل على العنصر الأول بشكل آمن
  T? get firstOrNull => isEmpty ? null : first;

  /// احصل على العنصر الأخير بشكل آمن
  T? get lastOrNull => isEmpty ? null : last;
}
