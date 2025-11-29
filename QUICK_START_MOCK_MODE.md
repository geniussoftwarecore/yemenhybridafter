# ⚡ البدء السريع - وضع البيانات الوهمية

## 🚀 الخطوة 1: الإعداد الأولي (مرة واحدة فقط)

```bash
# 1. الانتقال لمجلد المشروع
cd frontend/yaman_hybrid_flutter_app

# 2. تثبيت التبعيات
flutter pub get

# 3. (اختياري) بناء الكود المُولد
dart run build_runner build
```

---

## ✅ الخطوة 2: التحقق من التكوين

تأكد من أن هذا الملف يحتوي على:
```
File: lib/core/config/app_config.dart
```

وتحقق من هذا السطر:
```dart
static const bool USE_MOCK_DATA = true;  // ✅ يجب أن يكون true
```

---

## 🖥️ الخطوة 3: التشغيل على الويب

### الطريقة الأسهل:
```bash
flutter run -d chrome
```

### بتعريف صريح:
```bash
flutter run -d chrome --dart-define=USE_MOCK=true
```

### في وضع Release (أسرع):
```bash
flutter run -d chrome --release
```

---

## 📱 الخطوة 4: التشغيل على أندرويد

### خطوة 1: تشغيل محاكي (إذا لم يكن يعمل)
```bash
emulator -avd <emulator_name>
```

### خطوة 2: التحقق من المحاكيات المتاحة
```bash
flutter devices
```

### خطوة 3: التشغيل
```bash
flutter run -d emulator-5554
```

---

## 🍎 الخطوة 5: التشغيل على iOS (Mac فقط)

```bash
flutter run -d all  # تشغيل على جميع الأجهزة المتاحة
```

---

## 🧪 اختبار سريع

### قائمة بيانات تسجيل الدخول الجاهزة:

| البريد | كلمة المرور | الدور |
|------|-----------|------|
| `admin@yaman-workshop.com` | `أي شيء` | مسؤول |
| `tech@yaman-workshop.com` | `أي شيء` | فني |
| `sales@yaman-workshop.com` | `أي شيء` | مبيعات |
| `supervisor@yaman-workshop.com` | `أي شيء` | مدير |
| `engineer@yaman-workshop.app` | `أي شيء` | مهندس |
| `guide@yaman-workshop.com` | `أي شيء` | إرشاد |

```
💡 ملاحظة: كلمة المرور يمكن أن تكون أي شيء في وضع Mock!
```

---

## 🐛 حل المشاكل الشائعة

### ❌ "الشاشة بيضاء"
```bash
# حاول إعادة تشغيل الـ dev server
flutter clean
flutter pub get
flutter run -d chrome
```

### ❌ "خطأ في الـ Build"
```bash
# قم بتنظيف وإعادة البناء
flutter clean
dart run build_runner clean
dart run build_runner build
flutter pub get
flutter run -d chrome
```

### ❌ "لا يوجد جهاز متاح"
```bash
# قائمة الأجهزة المتاحة
flutter devices

# إذا لم يظهر شيء، شغّل المحاكي يدوياً أو الويب:
flutter run -d chrome
```

### ❌ "البيانات الوهمية لا تظهر"
1. افتح `lib/core/config/app_config.dart`
2. تأكد أن `USE_MOCK_DATA = true`
3. افحص console للأخطاء
4. حاول إعادة التشغيل

---

## 📊 سجلات التصحيح

لمشاهدة السجلات التفصيلية:

```bash
# تشغيل مع سجلات Debug مفصلة
flutter run -d chrome -v

# أو بدون -v للسجلات المختصرة
flutter run -d chrome
```

البحث عن:
- `🔐 [Mock]` - عمليات المصادقة
- `📋 [Mock]` - استدعاءات البيانات
- `✨ [Mock]` - عمليات الإنشاء
- `✏️ [Mock]` - عمليات التحديث
- `🗑️ [Mock]` - عمليات الحذف

---

## 🎮 اختبار سريع لكل الشاشات

```bash
# 1. شاشة تسجيل الدخول
   → البريد: admin@yaman-workshop.com
   → كلمة المرور: أي شيء

# 2. Dashboard
   → تحقق من الإحصائيات

# 3. العملاء
   → شاهد قائمة 3 عملاء
   → جرب البحث

# 4. المركبات
   → شاهد المركبات المتاحة
   → حاول إضافة مركبة جديدة

# 5. الفحوصات
   → شاهد الفحوصات
   → جرب تغيير الحالة

# 6. أوامر العمل
   → شاهد الأوامر
   → جرب الإنشاء

# 7. العروض
   → شاهد العروض
   → جرب تغيير الحالة

# 8. الدردشة
   → جرب إرسال رسالة
   → تحقق من السجل
```

---

## 📝 نصائح مفيدة

### إذا كان التطبيق بطيء:
```dart
// في lib/core/config/app_config.dart
static const Duration MOCK_DELAY = Duration(milliseconds: 200);  // من 800
```

### إذا أردت بيانات مختلفة:
```dart
// عدّل lib/core/mock/mock_data.dart
// مثلاً أضف عميل جديد:
MockData.mockCustomers.add(...);
```

### إذا أردت تتبع النشاط:
```bash
# شغّل مع verbose flag
flutter run -v
# ابحث عن [Mock] في الـ output
```

---

## 🔄 التبديل بين Mock و API الحقيقي

### للتبديل للـ Mock:
```dart
// lib/core/config/app_config.dart
static const bool USE_MOCK_DATA = true;
```

### للتبديل للـ API الحقيقي:
```dart
// lib/core/config/app_config.dart
static const bool USE_MOCK_DATA = false;

// تأكد أن Backend يعمل قبل هذا!
// docker-compose up -d
```

---

## 📚 الملفات المهمة

```
lib/
├── core/
│   ├── config/
│   │   └── app_config.dart ⭐ (غيّر USE_MOCK_DATA هنا)
│   └── mock/
│       ├── mock_data.dart (البيانات الوهمية)
│       ├── mock_user_repository.dart (خدمة المستخدمين)
│       ├── mock_services.dart (الخدمات الأخرى)
│       └── mock_provider_factory.dart (Providers)
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── customers/
│   ├── vehicles/
│   ├── inspections/
│   ├── work_orders/
│   ├── quotes/
│   ├── chat/
│   └── ... (المزيد من الميزات)
└── main.dart
```

---

## 🎯 استهداف الاختبار

```
الهدف 1: التحقق من تصميم الواجهات ✅
الهدف 2: اختبار تفاعل المستخدم ✅
الهدف 3: اختبار التنقل بين الشاشات ✅
الهدف 4: اختبار عرض البيانات ✅
الهدف 5: اختبار معالجة الأخطاء ✅
```

---

## 📞 حالات الاستخدام

### ✅ استخدم Mock Data عندما:
- تختبر الواجهات (UI)
- تختبر التنقل (Navigation)
- تختبر الحالات المرئية (States)
- تريد تطوير بدون Backend
- تريد عمل بطيء الإنترنت

### ❌ لا تستخدم Mock Data عندما:
- تحتاج لـ Database حقيقي
- تحتاج لحسابات معقدة
- تحتاج لتكامل مع أنظمة خارجية
- تريد بيانات دائمة محفوظة
- أنت في مرحلة الإنتاج

---

## ✨ خصائص المحاكاة

| الميزة | الوصف |
|------|-------|
| **البيانات المحلية** | بيانات مدمجة في التطبيق |
| **التأخير الزمني** | محاكاة تأخير الشبكة |
| **عمليات CRUD** | إنشاء، قراءة، تحديث، حذف |
| **البحث والتصفية** | يعمل على البيانات المحلية |
| **الأدوار المختلفة** | 6 أدوار مختلفة متاحة |
| **رسائل Debug** | سجلات تفصيلية في Console |

---

## 🎓 الخطوة التالية

بعد انتهاء الاختبار:

1. **توثيق المشاكل** → انظر إلى `MOCK_DATA_TESTING_CHECKLIST.md`
2. **إصلاح الأخطاء** → عدّل الواجهات المطلوبة
3. **توثيق النتائج** → اكتب التقرير
4. **إعادة الاختبار** → تأكد من الإصلاحات
5. **الانتقال للـ Backend** → فعّل API الحقيقي

---

## 💾 حفظ التقدم

### لحفظ قائمة الاختبار:
```bash
# انسخ الملف وأضفه للتحكم بالإصدارات
cp MOCK_DATA_TESTING_CHECKLIST.md MOCK_DATA_TESTING_CHECKLIST_<DATE>.md
```

---

## 🚀 أوامر مفيدة إضافية

```bash
# إعادة تثبيت التبعيات
flutter pub get --offline

# حذف ملفات الـ build المؤقتة
flutter clean

# فحص الكود
dart analyze

# تشغيل الاختبارات (إن وجدت)
flutter test

# بناء web optimized
flutter build web --web-renderer html

# عرض استخدام الذاكرة
flutter run -d chrome --profile
```

---

## 📖 المراجع والوثائق

- 📄 `MOCK_DATA_SETUP_GUIDE.md` - دليل التثبيت الكامل
- ✅ `MOCK_DATA_TESTING_CHECKLIST.md` - قائمة الاختبار
- 🏭 `lib/core/config/app_config.dart` - الإعدادات
- 📊 `lib/core/mock/mock_data.dart` - البيانات

---

**آخر تحديث**: يناير 2025
**الإصدار**: 1.0.0
**الحالة**: ✅ جاهز للاستخدام