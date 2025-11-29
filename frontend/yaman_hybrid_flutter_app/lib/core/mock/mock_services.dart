import 'package:yaman_hybrid_flutter_app/core/config/app_config.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_data.dart';
import 'package:yaman_hybrid_flutter_app/shared/models/inspection_model.dart';
import 'package:flutter/foundation.dart';

/// ============================================
/// Mock Customer Service
/// ============================================
class MockCustomerService {
  Future<List<Map<String, dynamic>>> getAllCustomers() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📋 [Mock] جلب جميع العملاء');
    return MockData.mockCustomers;
  }

  Future<Map<String, dynamic>?> getCustomerById(String customerId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔍 [Mock] جلب بيانات العميل: $customerId');
    try {
      return MockData.mockCustomers.firstWhere(
        (customer) => customer['id'] == customerId,
      );
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>> createCustomer(
    Map<String, dynamic> customerData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✨ [Mock] إنشاء عميل جديد');

    final newCustomer = {
      'id': 'C${MockData.mockCustomers.length + 1}',
      'name': customerData['name'] ?? '',
      'email': customerData['email'] ?? '',
      'phone': customerData['phone'] ?? '',
      'city': customerData['city'] ?? '',
      'address': customerData['address'] ?? '',
      'status': 'active',
      'createdAt': DateTime.now(),
    };

    MockData.mockCustomers.add(newCustomer);
    return newCustomer;
  }

  Future<void> deleteCustomer(String customerId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🗑️ [Mock] حذف العميل: $customerId');
    MockData.mockCustomers.removeWhere((c) => c['id'] == customerId);
  }

  Future<List<Map<String, dynamic>>> searchCustomers(String query) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔎 [Mock] البحث عن عملاء: $query');
    return MockData.mockCustomers
        .where(
          (customer) =>
              customer['name'].toLowerCase().contains(query.toLowerCase()) ||
              customer['email'].toLowerCase().contains(query.toLowerCase()) ||
              customer['phone'].contains(query),
        )
        .toList();
  }
}

/// ============================================
/// Mock Vehicle Service
/// ============================================
class MockVehicleService {
  Future<List<Map<String, dynamic>>> getAllVehicles() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🚗 [Mock] جلب جميع المركبات');
    return MockData.mockVehicles;
  }

  Future<List<Map<String, dynamic>>> getVehiclesByCustomerId(
    String customerId,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🚗 [Mock] جلب مركبات العميل: $customerId');
    return MockData.mockVehicles
        .where((vehicle) => vehicle['customerId'] == customerId)
        .toList();
  }

  Future<Map<String, dynamic>?> getVehicleById(String vehicleId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔍 [Mock] جلب بيانات المركبة: $vehicleId');
    try {
      return MockData.mockVehicles.firstWhere(
        (vehicle) => vehicle['id'] == vehicleId,
      );
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>> createVehicle(
    Map<String, dynamic> vehicleData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✨ [Mock] إنشاء مركبة جديدة');

    final newVehicle = {
      'id': 'V${MockData.mockVehicles.length + 1}',
      'customerId': vehicleData['customer_id'] ?? '',
      'brand': vehicleData['brand'] ?? '',
      'model': vehicleData['model'] ?? '',
      'year': vehicleData['year'] ?? 2024,
      'color': vehicleData['color'] ?? '',
      'licensePlate': vehicleData['plate_number'] ?? '',
      'vin': vehicleData['vin_number'] ?? '',
      'createdAt': DateTime.now(),
      'status': 'active',
    };

    MockData.mockVehicles.add(newVehicle);
    return newVehicle;
  }

  Future<void> deleteVehicle(String vehicleId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🗑️ [Mock] حذف المركبة: $vehicleId');
    MockData.mockVehicles.removeWhere((v) => v['id'] == vehicleId);
  }
}

/// ============================================
/// Mock Service Catalog Service
/// ============================================
class MockServiceCatalogService {
  Future<List<Map<String, dynamic>>> getAllServices() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📋 [Mock] جلب جميع الخدمات');
    return MockData.mockServices;
  }

  Future<Map<String, dynamic>?> getServiceById(String serviceId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔍 [Mock] جلب بيانات الخدمة: $serviceId');
    try {
      return MockData.mockServices.firstWhere(
        (service) => service['id'] == serviceId,
      );
    } catch (e) {
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> getServicesByCategory(
    String category,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔎 [Mock] جلب الخدمات حسب الفئة: $category');
    return MockData.mockServices
        .where((service) => service['category'] == category)
        .toList();
  }

  Future<Map<String, dynamic>> createService(
    Map<String, dynamic> serviceData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✨ [Mock] إنشاء خدمة جديدة');

    final newService = {
      'id': 'S${MockData.mockServices.length + 1}',
      'name': serviceData['name'] ?? '',
      'description': serviceData['description'] ?? '',
      'category': serviceData['category'] ?? '',
      'price': serviceData['price'] ?? 0.0,
      'duration': serviceData['duration'] ?? '',
      'status': 'active',
    };

    MockData.mockServices.add(newService);
    return newService;
  }

  Future<void> deleteService(String serviceId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🗑️ [Mock] حذف الخدمة: $serviceId');
    MockData.mockServices.removeWhere((s) => s['id'] == serviceId);
  }
}

/// ============================================
/// Mock Inspection Service
/// ============================================
class MockInspectionService {
  Future<List<Inspection>> getAllInspections() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📋 [Mock] جلب جميع الفحوصات');
    return MockData.mockInspections;
  }

  Future<Inspection?> getInspectionById(int inspectionId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔍 [Mock] جلب بيانات الفحص: $inspectionId');
    try {
      return MockData.mockInspections.firstWhere(
        (inspection) => inspection.id == inspectionId,
      );
    } catch (e) {
      return null;
    }
  }

  Future<List<Inspection>> getInspectionsByVehicleId(int vehicleId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔎 [Mock] جلب فحوصات المركبة: $vehicleId');
    return MockData.mockInspections
        .where((inspection) => inspection.vehicleId == vehicleId)
        .toList();
  }

  Future<Inspection> createInspection(
    Map<String, dynamic> inspectionData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✨ [Mock] إنشاء فحص جديد');

    final newInspection = Inspection(
      id: MockData.mockInspections.length + 1,
      customerId: inspectionData['customer_id'] ?? 1,
      vehicleId: inspectionData['vehicle_id'] ?? 1,
      inspectionType: inspectionData['inspection_type'] ?? 'standard',
      findings: inspectionData['findings'] ?? 'لم يتم العثور على مشاكل',
      recommendations:
          inspectionData['recommendations'] ?? 'الصيانة الدورية فقط',
      status: 'pending',
      priorityLevel: inspectionData['priority_level'] ?? 2,
      createdAt: DateTime.now(),
    );

    MockData.mockInspections.add(newInspection);
    return newInspection;
  }

  Future<void> updateInspectionStatus(int inspectionId, String status) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) {
      print('✏️ [Mock] تحديث حالة الفحص: $inspectionId -> $status');
    }

    final index = MockData.mockInspections.indexWhere(
      (inspection) => inspection.id == inspectionId,
    );

    if (index >= 0) {
      final inspection = MockData.mockInspections[index];
      MockData.mockInspections[index] = inspection.copyWith(status: status);
    }
  }

  Future<void> deleteInspection(int inspectionId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🗑️ [Mock] حذف الفحص: $inspectionId');
    MockData.mockInspections.removeWhere((i) => i.id == inspectionId);
  }
}

/// ============================================
/// Mock Work Order Service
/// ============================================
class MockWorkOrderService {
  Future<List<Map<String, dynamic>>> getAllWorkOrders() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📋 [Mock] جلب جميع أوامر العمل');
    return MockData.mockWorkOrders.values.toList();
  }

  Future<Map<String, dynamic>> createWorkOrder(
    Map<String, dynamic> orderData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✨ [Mock] إنشاء أمر عمل جديد');

    final workOrderId = 'WO${MockData.mockWorkOrders.length + 1}';
    final newOrder = {
      'id': workOrderId,
      'inspectionId': orderData['inspection_id'] ?? '',
      'customerId': orderData['customer_id'] ?? '',
      'vehicleId': orderData['vehicle_id'] ?? '',
      'status': 'pending',
      'priority': orderData['priority'] ?? 'medium',
      'createdDate': DateTime.now(),
      'completionDate': null,
      'description': orderData['description'] ?? '',
      'estimatedCost': orderData['estimated_cost'] ?? 0.0,
      'actualCost': null,
    };

    MockData.mockWorkOrders[workOrderId] = newOrder;
    return newOrder;
  }

  Future<void> updateWorkOrderStatus(String workOrderId, String status) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) {
      print('✏️ [Mock] تحديث حالة أمر العمل: $workOrderId -> $status');
    }

    if (MockData.mockWorkOrders.containsKey(workOrderId)) {
      MockData.mockWorkOrders[workOrderId]!['status'] = status;
      if (status == 'مكتملة') {
        MockData.mockWorkOrders[workOrderId]!['completionDate'] =
            DateTime.now();
      }
    }
  }
}

/// ============================================
/// Mock Quote Service
/// ============================================
class MockQuoteService {
  Future<List<Map<String, dynamic>>> getAllQuotes() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📋 [Mock] جلب جميع العروض');
    return MockData.mockQuotes.values.toList();
  }

  Future<Map<String, dynamic>?> getQuoteById(String quoteId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔍 [Mock] جلب بيانات العرض: $quoteId');
    return MockData.mockQuotes[quoteId];
  }

  Future<Map<String, dynamic>> createQuote(
    Map<String, dynamic> quoteData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✨ [Mock] إنشاء عرض جديد');

    final quoteId = 'Q${MockData.mockQuotes.length + 1}';
    final newQuote = {
      'id': quoteId,
      'workOrderId': quoteData['work_order_id'] ?? '',
      'customerId': quoteData['customer_id'] ?? '',
      'description': quoteData['description'] ?? '',
      'totalPrice': quoteData['total_price'] ?? 0.0,
      'discount': quoteData['discount'] ?? 0.0,
      'finalPrice':
          (quoteData['total_price'] ?? 0.0) - (quoteData['discount'] ?? 0.0),
      'status': 'pending',
      'createdDate': DateTime.now(),
      'expiryDate': DateTime.now().add(const Duration(days: 30)),
    };

    MockData.mockQuotes[quoteId] = newQuote;
    return newQuote;
  }

  Future<void> updateQuoteStatus(String quoteId, String status) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✏️ [Mock] تحديث حالة العرض: $quoteId -> $status');

    if (MockData.mockQuotes.containsKey(quoteId)) {
      MockData.mockQuotes[quoteId]!['status'] = status;
    }
  }
}

/// ============================================
/// Mock Chat Service
/// ============================================
class MockChatService {
  Future<List<Map<String, dynamic>>> getMessages(
    int userId,
    int otherUserId,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('💬 [Mock] جلب رسائل المحادثة');
    return MockData.mockChatMessages
        .where(
          (msg) =>
              (msg['fromUserId'] == userId && msg['toUserId'] == otherUserId) ||
              (msg['fromUserId'] == otherUserId && msg['toUserId'] == userId),
        )
        .toList();
  }

  Future<void> sendMessage(int fromUserId, int toUserId, String message) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📤 [Mock] إرسال رسالة');

    MockData.mockChatMessages.add({
      'id': 'MSG${MockData.mockChatMessages.length + 1}',
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'message': message,
      'timestamp': DateTime.now(),
      'isRead': false,
    });
  }
}

/// ============================================
/// Mock Report Service
/// ============================================
class MockReportService {
  Future<List<Map<String, dynamic>>> getDailyReports() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📊 [Mock] جلب التقارير اليومية');
    return MockData.mockReports
        .where((report) => report['type'] == 'يومي')
        .toList();
  }

  Future<List<Map<String, dynamic>>> getMonthlyReports() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📊 [Mock] جلب التقارير الشهرية');
    return MockData.mockReports
        .where((report) => report['type'] == 'شهري')
        .toList();
  }

  Future<Map<String, dynamic>> generateReport(
    String reportType,
    DateTime date,
  ) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📊 [Mock] إنشاء تقرير جديد');

    return {
      'id': 'R${MockData.mockReports.length + 1}',
      'type': reportType,
      'date': date,
      'totalOrders': 50,
      'completedOrders': 45,
      'revenue': 15000.0,
      'description': 'تقرير محدث',
    };
  }
}

/// ============================================
/// Mock Notification Service
/// ============================================
class MockNotificationService {
  Future<List<Map<String, dynamic>>> getNotifications() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🔔 [Mock] جلب الإشعارات');
    return MockData.mockNotifications;
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('✅ [Mock] تعليم الإشعار كمقروء');

    final index = MockData.mockNotifications.indexWhere(
      (notif) => notif['id'] == notificationId,
    );
    if (index >= 0) {
      MockData.mockNotifications[index]['read'] = true;
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('🗑️ [Mock] حذف الإشعار');
    MockData.mockNotifications.removeWhere((n) => n['id'] == notificationId);
  }
}

/// ============================================
/// Mock Inventory Service
/// ============================================
class MockInventoryService {
  Future<List<Map<String, dynamic>>> getAllInventory() async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📦 [Mock] جلب المخزون');
    return MockData.mockInventory;
  }

  Future<void> updateInventoryQuantity(String itemId, int newQuantity) async {
    await Future.delayed(AppConfig.mockDelay);
    if (kDebugMode) print('📦 [Mock] تحديث كمية المخزون: $itemId');

    final index = MockData.mockInventory.indexWhere(
      (item) => item['id'] == itemId,
    );
    if (index >= 0) {
      MockData.mockInventory[index]['quantity'] = newQuantity;
    }
  }
}
