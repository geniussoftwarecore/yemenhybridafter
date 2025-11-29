/// تكوين التطبيق الشامل
/// يتحكم في استخدام Mock Data والـ API الحقيقية
class AppConfig {
  /// استخدام البيانات الوهمية (Mock Data)
  /// تعيين هذا إلى true لتشغيل التطبيق بدون Backend
  static const bool useMockData = true;

  /// عنوان الـ API الأساسي (عند استخدام API حقيقي)
  static const String apiBaseUrl = 'http://localhost:8001';

  /// تأخير محاكاة لجعل التجربة أقرب للواقع
  static const Duration mockDelay = Duration(milliseconds: 800);

  /// وضع Debug
  static const bool debugMode = true;

  /// اسم التطبيق
  static const String appName = 'نظام إدارة ورش يمن الهجين';

  /// الإصدار
  static const String appVersion = '1.0.0';

  /// الترخيص الافتراضي
  static const String defaultLicense = 'Basic';

  /// المنطقة الزمنية الافتراضية
  static const String defaultTimezone = 'Asia/Aden';

  /// اللغة الافتراضية
  static const String defaultLanguage = 'ar';
}
