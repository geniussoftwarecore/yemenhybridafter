# 💻 أمثلة عملية لاستخدام Mock Data

## 1️⃣ مثال: تحديث Auth Provider للاستخدام مع Mock

### ملف: `lib/features/auth/presentation/providers/auth_provider.dart`

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/config/app_config.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_user_repository.dart';
import 'package:yaman_hybrid_flutter_app/shared/models/user_model.dart';

// Auth State Provider
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<AuthState> {
  final Ref ref;

  AuthNotifier(this.ref) : super(const AuthState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true);

    try {
      final mockUserRepository = 
          MockProviderFactory.getMockUserRepository(ref);

      // استدعاء Mock User Repository
      final response = await mockUserRepository.login(email, password);

      state = state.copyWith(
        isLoading: false,
        user: response.user,
        accessToken: response.accessToken,
        isLoggedIn: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        isLoggedIn: false,
      );
    }
  }

  Future<void> register(String email, String password, String fullName) async {
    state = state.copyWith(isLoading: true);

    try {
      final mockUserRepository = 
          MockProviderFactory.getMockUserRepository(ref);

      final response = await mockUserRepository.register({
        'email': email,
        'password': password,
        'full_name': fullName,
        'username': email.split('@')[0],
      });

      state = state.copyWith(
        isLoading: false,
        user: response.user,
        accessToken: response.accessToken,
        isLoggedIn: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        isLoggedIn: false,
      );
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);

    try {
      final mockUserRepository = 
          MockProviderFactory.getMockUserRepository(ref);
      
      await mockUserRepository.logout();

      state = const AuthState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}

class AuthState {
  final UserModel? user;
  final String? accessToken;
  final bool isLoggedIn;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.user,
    this.accessToken,
    this.isLoggedIn = false,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    UserModel? user,
    String? accessToken,
    bool? isLoggedIn,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      accessToken: accessToken ?? this.accessToken,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
```

---

## 2️⃣ مثال: استخدام Mock Customer Service

### ملف: `lib/features/customers/presentation/providers/customer_provider.dart`

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/config/app_config.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';
import 'package:yaman_hybrid_flutter_app/shared/models/customer_model.dart';

// قائمة العملاء
final customersProvider = FutureProvider<List<CustomerModel>>((ref) async {
  final mockCustomerService = 
      MockProviderFactory.getMockCustomerService(ref);
  
  return mockCustomerService.getAllCustomers();
});

// بحث العملاء
final searchCustomersProvider = 
    FutureProvider.family<List<CustomerModel>, String>((ref, query) async {
  final mockCustomerService = 
      MockProviderFactory.getMockCustomerService(ref);
  
  if (query.isEmpty) {
    return mockCustomerService.getAllCustomers();
  }
  
  return mockCustomerService.searchCustomers(query);
});

// عميل محدد
final customerDetailsProvider = 
    FutureProvider.family<CustomerModel?, String>((ref, customerId) async {
  final mockCustomerService = 
      MockProviderFactory.getMockCustomerService(ref);
  
  return mockCustomerService.getCustomerById(customerId);
});

// عميل الإضافة
final createCustomerProvider = 
    FutureProvider.family<CustomerModel, Map<String, dynamic>>((ref, data) async {
  final mockCustomerService = 
      MockProviderFactory.getMockCustomerService(ref);
  
  return mockCustomerService.createCustomer(data);
});
```

### استخدام في Widget:

```dart
class CustomerListScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customersAsyncValue = ref.watch(customersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('العملاء')),
      body: customersAsyncValue.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text('خطأ: $error')),
        data: (customers) => ListView.builder(
          itemCount: customers.length,
          itemBuilder: (context, index) {
            final customer = customers[index];
            return ListTile(
              title: Text(customer.name),
              subtitle: Text(customer.email),
              onTap: () {
                // انتقل لصفحة التفاصيل
              },
            );
          },
        ),
      ),
    );
  }
}
```

---

## 3️⃣ مثال: استخدام Mock Inspection Service

### ملف: `lib/features/inspections/presentation/providers/inspection_provider.dart`

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';
import 'package:yaman_hybrid_flutter_app/shared/models/inspection_model.dart';

// قائمة الفحوصات
final inspectionsProvider = FutureProvider<List<InspectionModel>>((ref) async {
  final mockInspectionService = 
      MockProviderFactory.getMockInspectionService(ref);
  
  return mockInspectionService.getAllInspections();
});

// فحوصات المركبة
final vehicleInspectionsProvider = 
    FutureProvider.family<List<InspectionModel>, String>((ref, vehicleId) async {
  final mockInspectionService = 
      MockProviderFactory.getMockInspectionService(ref);
  
  return mockInspectionService.getInspectionsByVehicleId(vehicleId);
});

// إنشاء فحص
final createInspectionProvider = 
    FutureProvider.family<InspectionModel, Map<String, dynamic>>((ref, data) async {
  final mockInspectionService = 
      MockProviderFactory.getMockInspectionService(ref);
  
  return mockInspectionService.createInspection(data);
});

// تحديث حالة الفحص
final updateInspectionStatusProvider = FutureProvider.family<void, 
    (String inspectionId, String status)>((ref, params) async {
  final mockInspectionService = 
      MockProviderFactory.getMockInspectionService(ref);
  
  await mockInspectionService.updateInspectionStatus(
    params.$1,
    params.$2,
  );
  
  // تحديث البيانات
  ref.invalidate(inspectionsProvider);
});
```

### استخدام في Widget:

```dart
class InspectionCreationPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء فحص جديد')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // نموذج الإدخال
            ElevatedButton(
              onPressed: () async {
                final result = await ref.read(
                  createInspectionProvider({
                    'vehicle_id': 'V001',
                    'customer_id': 'C001',
                    'inspection_type': 'عادي',
                    'priority': 'عالية',
                    'created_by': 1,
                    'notes': 'فحص أولي',
                  }).future,
                );
                
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تم إنشاء الفحص: ${result.id}')),
                  );
                }
              },
              child: const Text('إنشاء فحص'),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 4️⃣ مثال: استخدام Mock Work Order Service

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';

// قائمة أوامر العمل
final workOrdersProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final mockWOService = 
      MockProviderFactory.getMockWorkOrderService(ref);
  
  return mockWOService.getAllWorkOrders();
});

// أمر عمل محدد
final workOrderDetailsProvider = 
    FutureProvider.family<Map<String, dynamic>?, String>((ref, woId) async {
  final mockWOService = 
      MockProviderFactory.getMockWorkOrderService(ref);
  
  return mockWOService.getWorkOrderById(woId);
});

// تحديث حالة أمر العمل
final updateWorkOrderStatusProvider = FutureProvider.family<void, 
    (String workOrderId, String status)>((ref, params) async {
  final mockWOService = 
      MockProviderFactory.getMockWorkOrderService(ref);
  
  await mockWOService.updateWorkOrderStatus(params.$1, params.$2);
  
  // إعادة تحميل البيانات
  ref.invalidate(workOrdersProvider);
});

// مثال الاستخدام في Widget
class WorkOrderDetailScreen extends ConsumerWidget {
  final String workOrderId;

  const WorkOrderDetailScreen({required this.workOrderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final woAsyncValue = ref.watch(
      workOrderDetailsProvider(workOrderId),
    );

    return woAsyncValue.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        body: Center(child: Text('خطأ: $error')),
      ),
      data: (workOrder) => Scaffold(
        appBar: AppBar(title: Text('أمر عمل: ${workOrder?['id']}')),
        body: workOrder != null
            ? Column(
                children: [
                  Text('الحالة: ${workOrder['status']}'),
                  Text('السعر: ${workOrder['totalCost']} ريال'),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(
                        updateWorkOrderStatusProvider((
                          workOrderId,
                          'مكتملة',
                        )).future,
                      );
                    },
                    child: const Text('تحديث الحالة'),
                  ),
                ],
              )
            : const Text('أمر عمل غير موجود'),
      ),
    );
  }
}
```

---

## 5️⃣ مثال: استخدام Mock Quote Service

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';

// إنشاء عرض جديد
final createQuoteProvider = FutureProvider.family<
    Map<String, dynamic>,
    Map<String, dynamic>>((ref, data) async {
  final mockQuoteService = 
      MockProviderFactory.getMockQuoteService(ref);
  
  return mockQuoteService.createQuote(data);
});

// الاستخدام في صفحة إنشاء عرض
class QuoteCreationPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء عرض سعر')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final quote = await ref.read(
              createQuoteProvider({
                'customer_id': 'C001',
                'vehicle_id': 'V001',
                'inspection_id': 'INS001',
                'total_amount': 1500.0,
                'discount_percentage': 5.0,
                'final_amount': 1425.0,
                'items': [
                  {
                    'serviceId': 'S001',
                    'quantity': 1,
                    'unitPrice': 150.0,
                    'totalPrice': 150.0,
                  },
                ],
              }).future,
            );

            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم إنشاء العرض: ${quote['id']}'),
                ),
              );
            }
          },
          child: const Text('إنشاء عرض'),
        ),
      ),
    );
  }
}
```

---

## 6️⃣ مثال: استخدام Mock Chat Service

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';

// رسائل المحادثة
final chatMessagesProvider = 
    FutureProvider.family<List<Map<String, dynamic>>, 
        (int userId, int otherUserId)>((ref, params) async {
  final mockChatService = 
      MockProviderFactory.getMockChatService(ref);
  
  return mockChatService.getMessages(params.$1, params.$2);
});

// إرسال رسالة
final sendMessageProvider = FutureProvider.family<void, 
    (int fromUserId, int toUserId, String message)>((ref, params) async {
  final mockChatService = 
      MockProviderFactory.getMockChatService(ref);
  
  await mockChatService.sendMessage(
    params.$1,
    params.$2,
    params.$3,
  );
  
  // تحديث الرسائل
  ref.invalidate(chatMessagesProvider);
});

// مثال الاستخدام
class ChatScreen extends ConsumerWidget {
  final int currentUserId = 1;
  final int otherUserId = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messagesAsyncValue = ref.watch(
      chatMessagesProvider((currentUserId, otherUserId)),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('الدردشة')),
      body: Column(
        children: [
          Expanded(
            child: messagesAsyncValue.when(
              loading: () => 
                  const Center(child: CircularProgressIndicator()),
              error: (error, _) => 
                  Center(child: Text('خطأ: $error')),
              data: (messages) => ListView.builder(
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  return ListTile(
                    title: Text(message['message']),
                    subtitle: Text(message['timestamp'].toString()),
                  );
                },
              ),
            ),
          ),
          TextField(
            onSubmitted: (text) {
              ref.read(
                sendMessageProvider((
                  currentUserId,
                  otherUserId,
                  text,
                )).future,
              );
            },
            decoration: const InputDecoration(
              hintText: 'اكتب الرسالة...',
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 7️⃣ مثال: استخدام Mock Report Service

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';

// التقرير اليومي
final dailyReportProvider = 
    FutureProvider.family<Map<String, dynamic>, DateTime>((ref, date) async {
  final mockReportService = 
      MockProviderFactory.getMockReportService(ref);
  
  return mockReportService.getDailySummary(date);
});

// التقرير الشهري
final monthlyReportProvider = 
    FutureProvider.family<Map<String, dynamic>, DateTime>((ref, month) async {
  final mockReportService = 
      MockProviderFactory.getMockReportService(ref);
  
  return mockReportService.getMonthlySummary(month);
});

// مثال الاستخدام
class ReportsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyReportAsyncValue = ref.watch(
      dailyReportProvider(DateTime.now()),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: dailyReportAsyncValue.when(
        loading: () => 
            const Center(child: CircularProgressIndicator()),
        error: (error, _) => 
            Center(child: Text('خطأ: $error')),
        data: (report) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أوامر اليوم: ${report['totalWorkOrders']}'),
              Text('أوامر مكتملة: ${report['completedWorkOrders']}'),
              Text('إيراد اليوم: ${report['totalRevenue']} ريال'),
              Text('معدل الوقت: ${report['averageServiceTime']} دقيقة'),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 8️⃣ مثال: التبديل بين Mock و API الحقيقي

### ملف helper: `lib/core/services/service_locator.dart`

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/config/app_config.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_provider_factory.dart';
import 'package:yaman_hybrid_flutter_app/core/api/repositories/user_repository.dart';

/// Service Locator - توفير الخدمة الصحيحة حسب التكوين
final userRepositoryProvider = Provider<dynamic>((ref) {
  if (AppConfig.USE_MOCK_DATA) {
    // استخدام Mock
    return MockProviderFactory.getMockUserRepository(ref);
  } else {
    // استخدام API الحقيقي
    return UserRepository(ref);
  }
});

final customerServiceProvider = Provider<dynamic>((ref) {
  if (AppConfig.USE_MOCK_DATA) {
    return MockProviderFactory.getMockCustomerService(ref);
  } else {
    return CustomerService(ref);
  }
});

// استخدام في أي widget:
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userRepository = ref.watch(userRepositoryProvider);
    
    // يمكنك الآن استخدام userRepository بغض النظر عما إذا كان Mock أو API
  }
}
```

---

## 🎯 الخلاصة

جميع هذه الأمثلة توضح كيفية:
1. ✅ استخدام Mock Services بسهولة
2. ✅ التكامل مع Riverpod Providers
3. ✅ عرض البيانات في Widgets
4. ✅ معالجة الأحمال والأخطاء
5. ✅ تحديث البيانات عند التعديل
6. ✅ التبديل بين Mock و API الحقيقي

**استخدم هذه الأمثلة كمرجع لتطويرك!** 🚀