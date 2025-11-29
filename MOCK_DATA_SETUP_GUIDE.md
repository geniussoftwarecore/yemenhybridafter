# 🎯 دليل تفعيل نظام البيانات الوهمية (Mock Data)

## 📋 نظرة عامة

هذا النظام يسمح لك بتشغيل تطبيق Flutter **بالكامل بدون الحاجة لـ Backend**، باستخدام بيانات وهمية محلية (Mock Data) مُدمجة في التطبيق.

**الهدف**: اختبار واجهات المستخدم والتأكد من جاهزية التصميم دون الحاجة لـ Server.

---

## ✅ المميزات

- ✨ **تشغيل فوري**: لا تحتاج لبدء خوادم
- 🔄 **محاكاة واقعية**: تأخير زمني محاكي لجعل التجربة أقرب للواقع
- 📱 **دعم متعدد**: ويب + أندرويد + iOS
- 🎨 **اختبار كامل**: جميع الشاشات والميزات تعمل
- 🔧 **سهل التبديل**: تبديل بسيط بين Mock و API الحقيقي

---

## 🚀 الخطوات السريعة

### 1. التحقق من التكوين

افتح ملف التكوين:
```
lib/core/config/app_config.dart
```

تأكد أن الإعداد التالي مفعل:
```dart
static const bool USE_MOCK_DATA = true;  // ✅ يجب أن يكون true
```

### 2. تثبيت التبعيات

```bash
cd frontend/yaman_hybrid_flutter_app
flutter pub get
```

### 3. تشغيل التطبيق على الويب

```bash
flutter run -d chrome
```

أو مع تعريف الـ Mock Mode صراحةً:
```bash
flutter run -d chrome --dart-define=USE_MOCK=true
```

### 4. تشغيل التطبيق على أندرويد (في محاكي)

```bash
# إذا كان المحاكي يعمل بالفعل
flutter run -d emulator-5554

# أو للبحث عن المحاكيات المتاحة
flutter devices
```

---

## 📁 هيكل ملفات البيانات الوهمية

```
lib/core/
├── config/
│   └── app_config.dart              ← التكوين الرئيسي
├── mock/
│   ├── mock_data.dart               ← البيانات الوهمية (جميع النماذج)
│   ├── mock_user_repository.dart    ← خدمة المستخدمين
│   ├── mock_services.dart           ← جميع الخدمات الأخرى
│   └── mock_provider_factory.dart   ← مصنع Providers
```

---

## 📊 البيانات الوهمية المتوفرة

### 👥 المستخدمون (6 مستخدمين جاهزة)

| البريد | كلمة المرور | الدور | الوصف |
|-----|-----------|------|-------|
| `admin@yaman-workshop.com` | أي | Admin | مسؤول النظام |
| `tech@yaman-workshop.com` | أي | Reception Tech | فني الاستقبال |
| `sales@yaman-workshop.com` | أي | Sales | موظف المبيعات |
| `supervisor@yaman-workshop.com` | أي | Supervisor | مدير الورشة |
| `engineer@yaman-workshop.com` | أي | Engineer | المهندس |
| `guide@yaman-workshop.com` | أي | Guidance | مستشار التوجيه |

**ملاحظة**: في وضع Mock، **أي كلمة مرور** ستعمل لأي بريد مسجل!

### 🚗 المركبات
- 3 مركبات متنوعة (تويوتا، هيونداي، نيسان)
- مرتبطة بـ 3 عملاء

### 📋 الخدمات
- 5 خدمات متنوعة (صيانة، إصلاحات، تكييف، إلخ)
- كل خدمة لها سعر وأجزاء

### 🔎 الفحوصات
- 3 فحوصات (مكتملة، قيد الفحص، مجدولة)

### 📦 أوامر العمل
- 2 أمر عمل (مكتملة، قيد التنفيذ)

### 💰 العروض
- 1 عرض سعر (مقبولة)

### 💬 الرسائل والإشعارات
- رسائل دردشة تجريبية
- إشعارات نموذجية

### 📊 التقارير
- ملخص يومي وشهري

### 📦 المخزون
- 3 عناصر مخزون مختلفة

---

## 🔧 كيفية الاستخدام في الأكواد

### مثال 1: استخدام Mock Auth Repository

```dart
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mockUserRepo = MockProviderFactory.getMockUserRepository(ref);
    
    // استخدام الـ Mock Repository
    final response = await mockUserRepo.login(
      'admin@yaman-workshop.com',
      'any_password', // أي كلمة مرور تعمل!
    );
  }
}
```

### مثال 2: استخدام Mock Customer Service

```dart
final mockCustomerService = MockProviderFactory.getMockCustomerService(ref);
final customers = await mockCustomerService.getAllCustomers();
```

### مثال 3: استخدام Mock Inspection Service

```dart
final mockInspectionService = MockProviderFactory.getMockInspectionService(ref);
final inspections = await mockInspectionService.getAllInspections();
```

---

## 🔄 التبديل بين Mock و API الحقيقي

### الطريقة 1: عبر app_config.dart

```dart
// ✅ لاستخدام Mock Data
static const bool USE_MOCK_DATA = true;

// ❌ للتبديل للـ API الحقيقي
static const bool USE_MOCK_DATA = false;
```

### الطريقة 2: باستخدام Environment Variables

```bash
# تشغيل مع Mock
flutter run --dart-define=USE_MOCK=true

# تشغيل بدون Mock
flutter run --dart-define=USE_MOCK=false
```

---

## 📱 اختبار الشاشات الرئيسية

### 1. شاشة تسجيل الدخول
```
بريد: admin@yaman-workshop.com
كلمة المرور: أي شيء (test123, password, إلخ)
```

### 2. لوحة التحكم
- جميع الإحصائيات تظهر من MockData
- الرسوم البيانية تستخدم بيانات وهمية

### 3. إدارة العملاء
- إنشاء عميل جديد ✅
- عرض قائمة العملاء ✅
- البحث عن عميل ✅

### 4. إدارة المركبات
- عرض مركبات العميل ✅
- إضافة مركبة جديدة ✅

### 5. الفحوصات
- عرض الفحوصات ✅
- إنشاء فحص جديد ✅
- تغيير حالة الفحص ✅

### 6. أوامر العمل
- عرض أوامر العمل ✅
- إنشاء أمر عمل جديد ✅

### 7. العروض
- عرض العروض ✅
- إنشاء عرض جديد ✅

### 8. الدردشة
- إرسال رسائل ✅
- عرض المحادثات ✅

---

## 🐛 استكشاف الأخطاء

### المشكلة: "البيانات الوهمية لا تظهر"
**الحل**: 
1. تحقق أن `USE_MOCK_DATA = true`
2. افحص console لمعرفة سجلات Debug

### المشكلة: "تسجيل الدخول لا يعمل"
**الحل**:
1. استخدم بريد من القائمة أعلاه
2. كلمة المرور أي شيء!

### المشكلة: "الشاشات بطيئة"
**الحل**: 
- هذا طبيعي! المحاكاة أضافت تأخير زمني لجعل التجربة واقعية
- يمكنك تقليل `MOCK_DELAY` في `app_config.dart`

### المشكلة: "البيانات لا تتحدث عند الإنشاء"
**الحل**: 
- المحاكاة تحفظ البيانات في الذاكرة فقط (في الجلسة الحالية)
- عند إعادة تشغيل التطبيق، تعود للبيانات الأصلية

---

## 📝 إضافة بيانات وهمية جديدة

### لإضافة عميل جديد:

```dart
// في mock_data.dart
MockData.mockCustomers.add(
  CustomerModel(
    id: 'C004',
    name: 'أحمد محمد',
    email: 'customer4@example.com',
    phone: '967744444444',
    city: 'المكلا',
    address: 'شارع البحر',
    nationalId: '1234567890126',
    status: 'active',
    createdAt: DateTime.now(),
  ),
);
```

### لإضافة خدمة جديدة:

```dart
MockData.mockServices.add(
  ServiceModel(
    id: 'S006',
    name: 'تغيير الإطارات',
    description: 'استبدال الإطارات البالية',
    basePrice: 600.0,
    category: 'إطارات',
    estimatedDuration: 60,
    parts: ['إطارات'],
    isActive: true,
  ),
);
```

---

## 🎓 الخطوات التالية

### 1. بعد اختبار الواجهات:
- تصحيح أي مشاكل تصميمية
- التحقق من سلوك المكونات

### 2. للتبديل للـ API الحقيقي:
- تأكد أن Backend يعمل
- غير `USE_MOCK_DATA` إلى `false`
- اختبر الاتصال

### 3. للـ Production:
- استخدم Mock فقط في Development
- استخدم API الحقيقي في Production

---

## 💾 حفظ جلسة Mock Data

المحاكاة توفر `SharedPreferences` وهمية. إذا أردت حفظ البيانات:

```dart
// الكود سيعمل نفس الطريقة مع Mock و API الحقيقي
await _prefs.setString('user_id', '123');
```

---

## 🚨 ملاحظات مهمة

⚠️ **هذا نظام اختبار فقط** - لا تستخدمه في الإنتاج!

✅ **المميزات**:
- لا تحتاج Docker أو Backend
- تشغيل فوري
- مثالي للـ UI/UX Testing
- سهل التعديل والإضافة

❌ **القيود**:
- البيانات محلية (لا تتحفظ بين الجلسات)
- لا توجد قاعدة بيانات حقيقية
- لا توجد عمليات حساب معقدة

---

## 📞 التواصل والدعم

إذا واجهت أي مشاكل:
1. تحقق من السجلات (Console)
2. تأكد من التكوين
3. جرب إعادة التشغيل

---

**آخر تحديث**: يناير 2025
**الإصدار**: 1.0.0