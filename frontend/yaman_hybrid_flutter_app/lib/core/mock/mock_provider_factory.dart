import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaman_hybrid_flutter_app/core/config/app_config.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_user_repository.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_services.dart';
import 'package:flutter/foundation.dart';

/// ============================================
/// Mock Provider Factory
/// مصنع موحد لإنشاء جميع Mock Services
/// ============================================

/// Mock User Repository Provider
final mockUserRepositoryProvider = Provider<MockUserRepository>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock User Repository');
  }
  return MockUserRepository();
});

/// Mock Customer Service Provider
final mockCustomerServiceProvider = Provider<MockCustomerService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Customer Service');
  }
  return MockCustomerService();
});

/// Mock Vehicle Service Provider
final mockVehicleServiceProvider = Provider<MockVehicleService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Vehicle Service');
  }
  return MockVehicleService();
});

/// Mock Service Catalog Provider
final mockServiceCatalogProvider = Provider<MockServiceCatalogService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Service Catalog Service');
  }
  return MockServiceCatalogService();
});

/// Mock Inspection Service Provider
final mockInspectionServiceProvider = Provider<MockInspectionService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Inspection Service');
  }
  return MockInspectionService();
});

/// Mock Work Order Service Provider
final mockWorkOrderServiceProvider = Provider<MockWorkOrderService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Work Order Service');
  }
  return MockWorkOrderService();
});

/// Mock Quote Service Provider
final mockQuoteServiceProvider = Provider<MockQuoteService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Quote Service');
  }
  return MockQuoteService();
});

/// Mock Chat Service Provider
final mockChatServiceProvider = Provider<MockChatService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Chat Service');
  }
  return MockChatService();
});

/// Mock Report Service Provider
final mockReportServiceProvider = Provider<MockReportService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Report Service');
  }
  return MockReportService();
});

/// Mock Notification Service Provider
final mockNotificationServiceProvider = Provider<MockNotificationService>((
  ref,
) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Notification Service');
  }
  return MockNotificationService();
});

/// Mock Inventory Service Provider
final mockInventoryServiceProvider = Provider<MockInventoryService>((ref) {
  if (kDebugMode) {
    print('🏭 [Factory] إنشاء Mock Inventory Service');
  }
  return MockInventoryService();
});

/// ============================================
/// Application Mode Provider
/// يحدد ما إذا كان يجب استخدام Mock Data أم لا
/// ============================================
final useMockDataProvider = StateProvider<bool>((ref) {
  if (kDebugMode) {
    print('🔧 [Provider] استخدام Mock Data: ${AppConfig.useMockData}');
  }
  return AppConfig.useMockData;
});

/// ============================================
/// Centralized Service Getter
/// ============================================
class MockProviderFactory {
  /// الحصول على Mock User Repository
  static MockUserRepository getMockUserRepository(WidgetRef ref) {
    return ref.watch(mockUserRepositoryProvider);
  }

  /// الحصول على Mock Customer Service
  static MockCustomerService getMockCustomerService(WidgetRef ref) {
    return ref.watch(mockCustomerServiceProvider);
  }

  /// الحصول على Mock Vehicle Service
  static MockVehicleService getMockVehicleService(WidgetRef ref) {
    return ref.watch(mockVehicleServiceProvider);
  }

  /// الحصول على Mock Service Catalog
  static MockServiceCatalogService getMockServiceCatalog(WidgetRef ref) {
    return ref.watch(mockServiceCatalogProvider);
  }

  /// الحصول على Mock Inspection Service
  static MockInspectionService getMockInspectionService(WidgetRef ref) {
    return ref.watch(mockInspectionServiceProvider);
  }

  /// الحصول على Mock Work Order Service
  static MockWorkOrderService getMockWorkOrderService(WidgetRef ref) {
    return ref.watch(mockWorkOrderServiceProvider);
  }

  /// الحصول على Mock Quote Service
  static MockQuoteService getMockQuoteService(WidgetRef ref) {
    return ref.watch(mockQuoteServiceProvider);
  }

  /// الحصول على Mock Chat Service
  static MockChatService getMockChatService(WidgetRef ref) {
    return ref.watch(mockChatServiceProvider);
  }

  /// الحصول على Mock Report Service
  static MockReportService getMockReportService(WidgetRef ref) {
    return ref.watch(mockReportServiceProvider);
  }

  /// الحصول على Mock Notification Service
  static MockNotificationService getMockNotificationService(WidgetRef ref) {
    return ref.watch(mockNotificationServiceProvider);
  }

  /// الحصول على Mock Inventory Service
  static MockInventoryService getMockInventoryService(WidgetRef ref) {
    return ref.watch(mockInventoryServiceProvider);
  }
}
