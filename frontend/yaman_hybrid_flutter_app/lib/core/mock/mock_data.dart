import 'package:yaman_hybrid_flutter_app/shared/models/user_model.dart';
import 'package:yaman_hybrid_flutter_app/shared/models/inspection_model.dart';

/// فئة موحدة لجميع البيانات الوهمية
/// تحتوي على بيانات تجريبية لكل المكونات الرئيسية
class MockData {
  // ========================
  // بيانات المستخدمين
  // ========================
  static final Map<String, UserModel> mockUsers = {
    'admin@yaman-workshop.com': UserModel(
      id: 1,
      username: 'admin',
      email: 'admin@yaman-workshop.com',
      fullName: 'مسؤول النظام',
      phone: '967771234567',
      role: UserRole.admin,
      status: UserStatus.active,
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      profileImage: null,
    ),
    'tech@yaman-workshop.com': UserModel(
      id: 2,
      username: 'tech_reception',
      email: 'tech@yaman-workshop.com',
      fullName: 'فني الاستقبال',
      phone: '967772345678',
      role: UserRole.admin,
      status: UserStatus.active,
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      profileImage: null,
    ),
    'sales@yaman-workshop.com': UserModel(
      id: 3,
      username: 'sales_employee',
      email: 'sales@yaman-workshop.com',
      fullName: 'موظف المبيعات',
      phone: '967773456789',
      role: UserRole.sales,
      status: UserStatus.active,
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 150)),
      profileImage: null,
    ),
    'supervisor@yaman-workshop.com': UserModel(
      id: 4,
      username: 'workshop_supervisor',
      email: 'supervisor@yaman-workshop.com',
      fullName: 'مدير الورشة',
      phone: '967774567890',
      role: UserRole.supervisor,
      status: UserStatus.active,
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 200)),
      profileImage: null,
    ),
    'engineer@yaman-workshop.com': UserModel(
      id: 5,
      username: 'engineer_1',
      email: 'engineer@yaman-workshop.com',
      fullName: 'المهندس أحمد',
      phone: '967775678901',
      role: UserRole.engineer,
      status: UserStatus.active,
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 120)),
      profileImage: null,
    ),
    'guide@yaman-workshop.com': UserModel(
      id: 6,
      username: 'guidance_advisor',
      email: 'guide@yaman-workshop.com',
      fullName: 'مستشار التوجيه',
      phone: '967776789012',
      role: UserRole.admin,
      status: UserStatus.active,
      isActive: true,
      isVerified: true,
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      profileImage: null,
    ),
  };

  // ========================
  // بيانات العملاء
  // ========================
  static final List<Map<String, dynamic>> mockCustomers = [
    {
      'id': 'C001',
      'name': 'محمد علي',
      'email': 'customer1@example.com',
      'phone': '967711111111',
      'city': 'صنعاء',
      'address': 'شارع النيل - صنعاء',
      'status': 'active',
      'createdAt': DateTime.now().subtract(const Duration(days: 300)),
    },
    {
      'id': 'C002',
      'name': 'فاطمة محمد',
      'email': 'customer2@example.com',
      'phone': '967722222222',
      'city': 'عدن',
      'address': 'شارع الجيش - عدن',
      'status': 'active',
      'createdAt': DateTime.now().subtract(const Duration(days: 250)),
    },
    {
      'id': 'C003',
      'name': 'خالد محمود',
      'email': 'customer3@example.com',
      'phone': '967733333333',
      'city': 'تعز',
      'address': 'شارع القاهرة - تعز',
      'status': 'active',
      'createdAt': DateTime.now().subtract(const Duration(days: 200)),
    },
  ];

  // ========================
  // بيانات المركبات
  // ========================
  static final List<Map<String, dynamic>> mockVehicles = [
    {
      'id': 'V001',
      'licensePlate': 'ع ص 123',
      'brand': 'تويوتا',
      'model': 'كامري',
      'year': 2022,
      'color': 'رمادي',
      'vin': 'JTDKN3AU8J2234567',
      'customerId': 'C001',
      'status': 'active',
      'createdAt': DateTime.now().subtract(const Duration(days: 200)),
    },
    {
      'id': 'V002',
      'licensePlate': 'ع ع 456',
      'brand': 'هيونداي',
      'model': 'سانتا في',
      'year': 2023,
      'color': 'أبيض',
      'vin': 'KMHSH6A48JU234567',
      'customerId': 'C002',
      'status': 'active',
      'createdAt': DateTime.now().subtract(const Duration(days: 180)),
    },
    {
      'id': 'V003',
      'licensePlate': 'ع ر 789',
      'brand': 'نيسان',
      'model': 'بيك أب',
      'year': 2020,
      'color': 'أسود',
      'vin': 'JN1BF53K2AM234567',
      'customerId': 'C003',
      'status': 'active',
      'createdAt': DateTime.now().subtract(const Duration(days: 160)),
    },
  ];

  // ========================
  // بيانات الخدمات
  // ========================
  static final List<Map<String, dynamic>> mockServices = [
    {
      'id': 'S001',
      'name': 'تغيير الزيت والفلتر',
      'description': 'تغيير زيت المحرك وفلتر الزيت',
      'category': 'صيانة دورية',
      'price': 150.0,
      'duration': '30 دقيقة',
      'status': 'active',
    },
    {
      'id': 'S002',
      'name': 'فحص الفرامل',
      'description': 'فحص شامل لنظام الفرامل',
      'category': 'الفرامل',
      'price': 200.0,
      'duration': '45 دقيقة',
      'status': 'active',
    },
    {
      'id': 'S003',
      'name': 'تبديل الإطارات',
      'description': 'تبديل وتوازن الإطارات',
      'category': 'الإطارات',
      'price': 300.0,
      'duration': '60 دقيقة',
      'status': 'active',
    },
    {
      'id': 'S004',
      'name': 'فحص البطارية',
      'description': 'فحص البطارية والشحن',
      'category': 'الكهربائيات',
      'price': 100.0,
      'duration': '20 دقيقة',
      'status': 'active',
    },
    {
      'id': 'S005',
      'name': 'صيانة تكييف الهواء',
      'description': 'تنظيف وإعادة شحن نظام التكييف',
      'category': 'التكييف',
      'price': 250.0,
      'duration': '50 دقيقة',
      'status': 'active',
    },
  ];

  // ========================
  // بيانات الفحوصات
  // ========================
  static final List<Inspection> mockInspections = [
    Inspection(
      id: 1,
      customerId: 1,
      vehicleId: 1,
      inspectionType: 'فحص شامل',
      findings: 'المركبة بحالة جيدة بشكل عام، الزيت يحتاج تغيير',
      recommendations: 'تغيير الزيت وفحص الفرامل',
      status: 'completed',
      priorityLevel: 2,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Inspection(
      id: 2,
      customerId: 2,
      vehicleId: 2,
      inspectionType: 'فحص دوري',
      findings: 'الإطارات بحاجة لتبديل، البطارية ضعيفة',
      recommendations: 'تبديل الإطارات واستبدال البطارية',
      status: 'in_progress',
      priorityLevel: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Inspection(
      id: 3,
      customerId: 3,
      vehicleId: 3,
      inspectionType: 'فحص مخصص',
      findings: 'نظام التكييف لا يعمل بكفاءة',
      recommendations: 'صيانة التكييف وإعادة الشحن',
      status: 'scheduled',
      priorityLevel: 3,
      createdAt: DateTime.now().add(const Duration(days: 2)),
    ),
  ];

  // ========================
  // بيانات أوامر العمل
  // ========================
  static final Map<String, Map<String, dynamic>> mockWorkOrders = {
    'WO001': {
      'id': 'WO001',
      'inspectionId': '1',
      'customerId': 'C001',
      'vehicleId': 'V001',
      'status': 'مكتملة',
      'priority': 'عالي',
      'createdDate': DateTime.now().subtract(const Duration(days: 10)),
      'completionDate': DateTime.now().subtract(const Duration(days: 5)),
      'description': 'تغيير الزيت والفلتر',
      'estimatedCost': 150.0,
      'actualCost': 150.0,
    },
    'WO002': {
      'id': 'WO002',
      'inspectionId': '2',
      'customerId': 'C002',
      'vehicleId': 'V002',
      'status': 'قيد التنفيذ',
      'priority': 'عالي جداً',
      'createdDate': DateTime.now().subtract(const Duration(days: 5)),
      'completionDate': null,
      'description': 'تبديل الإطارات واستبدال البطارية',
      'estimatedCost': 600.0,
      'actualCost': null,
    },
  };

  // ========================
  // بيانات العروض
  // ========================
  static final Map<String, Map<String, dynamic>> mockQuotes = {
    'Q001': {
      'id': 'Q001',
      'workOrderId': 'WO001',
      'customerId': 'C001',
      'description': 'عرض سعر لصيانة المركبة',
      'totalPrice': 500.0,
      'discount': 50.0,
      'finalPrice': 450.0,
      'status': 'مقبول',
      'createdDate': DateTime.now().subtract(const Duration(days: 8)),
      'expiryDate': DateTime.now().add(const Duration(days: 7)),
    },
    'Q002': {
      'id': 'Q002',
      'workOrderId': 'WO002',
      'customerId': 'C002',
      'description': 'عرض سعر لتبديل الإطارات والبطارية',
      'totalPrice': 600.0,
      'discount': 0.0,
      'finalPrice': 600.0,
      'status': 'معلق',
      'createdDate': DateTime.now().subtract(const Duration(days: 3)),
      'expiryDate': DateTime.now().add(const Duration(days: 14)),
    },
  };

  // ========================
  // بيانات رسائل الدردشة
  // ========================
  static final List<Map<String, dynamic>> mockChatMessages = [
    {
      'id': 'MSG001',
      'fromUserId': 1,
      'toUserId': 3,
      'message': 'السلام عليكم، هل تم استقبال المركبة؟',
      'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
      'isRead': true,
    },
    {
      'id': 'MSG002',
      'fromUserId': 1,
      'toUserId': 2,
      'message': 'وعليكم السلام، المركبة قيد الفحص حالياً',
      'timestamp': DateTime.now().subtract(
        const Duration(hours: 1, minutes: 50),
      ),
      'isRead': true,
    },
  ];

  // ========================
  // بيانات التقارير
  // ========================
  static final List<Map<String, dynamic>> mockReports = [
    {
      'id': 'R001',
      'type': 'يومي',
      'date': DateTime.now(),
      'totalOrders': 15,
      'completedOrders': 12,
      'revenue': 3500.0,
      'description': 'تقرير الأداء اليومي',
    },
    {
      'id': 'R002',
      'type': 'شهري',
      'date': DateTime.now(),
      'totalOrders': 250,
      'completedOrders': 220,
      'revenue': 65000.0,
      'description': 'تقرير الأداء الشهري',
    },
  ];

  // ========================
  // بيانات الإشعارات
  // ========================
  static final List<Map<String, dynamic>> mockNotifications = [
    {
      'id': 'N001',
      'title': 'تحديث جديد',
      'message': 'تم استقبال مركبة جديدة',
      'type': 'info',
      'read': false,
      'createdAt': DateTime.now(),
    },
    {
      'id': 'N002',
      'title': 'تنبيه مهم',
      'message': 'عرض السعر Q001 تم قبوله من قبل العميل',
      'type': 'success',
      'read': false,
      'createdAt': DateTime.now().subtract(const Duration(hours: 1)),
    },
  ];

  // ========================
  // بيانات المخزون
  // ========================
  static final List<Map<String, dynamic>> mockInventory = [
    {
      'id': 'INV001',
      'name': 'فلتر الزيت',
      'category': 'أجزاء المحرك',
      'quantity': 25,
      'unitPrice': 25.0,
      'minStock': 5,
    },
    {
      'id': 'INV002',
      'name': 'زيت المحرك 5W30',
      'category': 'السوائل',
      'quantity': 40,
      'unitPrice': 30.0,
      'minStock': 10,
    },
    {
      'id': 'INV003',
      'name': 'مساحات الزجاج الأمامي',
      'category': 'الملحقات',
      'quantity': 15,
      'unitPrice': 45.0,
      'minStock': 3,
    },
  ];
}
