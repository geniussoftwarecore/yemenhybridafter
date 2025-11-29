import 'package:yaman_hybrid_flutter_app/core/config/app_config.dart';
import 'package:yaman_hybrid_flutter_app/core/mock/mock_data.dart';
import 'package:yaman_hybrid_flutter_app/shared/models/user_model.dart';
import 'package:yaman_hybrid_flutter_app/core/api/repositories/user_repository.dart';
import 'package:flutter/foundation.dart';

/// Mock User Repository - بديل عن UserRepository الحقيقي
/// يوفر بيانات وهمية لاختبار الواجهة دون الحاجة للـ Backend
class MockUserRepository {
  /// تسجيل الدخول بالبريد الإلكتروني وكلمة المرور
  Future<TokenResponse> login(String email, String password) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('🔐 [Mock] محاولة تسجيل دخول: $email');
    }

    // التحقق من البيانات
    if (MockData.mockUsers.containsKey(email)) {
      final user = MockData.mockUsers[email]!;
      if (kDebugMode) {
        print('✅ [Mock] تسجيل دخول ناجح: $email');
      }

      return TokenResponse(
        accessToken:
            'mock_token_${email}_${DateTime.now().millisecondsSinceEpoch}',
        refreshToken: 'mock_refresh_token_$email',
        expiresIn: 86400,
        user: user,
      );
    }

    // رفع استثناء إذا فشل تسجيل الدخول
    if (kDebugMode) {
      print('❌ [Mock] فشل تسجيل الدخول: بيانات غير صحيحة');
    }
    throw MockAuthException('بيانات تسجيل الدخول غير صحيحة');
  }

  /// تسجيل مستخدم جديد
  Future<TokenResponse> register(Map<String, dynamic> userData) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('📝 [Mock] تسجيل مستخدم جديد: ${userData['email']}');
    }

    // التحقق من أن البريد الإلكتروني غير مسجل مسبقاً
    if (MockData.mockUsers.containsKey(userData['email'])) {
      if (kDebugMode) {
        print('❌ [Mock] البريد الإلكتروني مسجل بالفعل');
      }
      throw MockAuthException('البريد الإلكتروني مسجل بالفعل');
    }

    // إنشاء مستخدم جديد
    final newUser = UserModel(
      id: MockData.mockUsers.length + 1,
      username: userData['username'] ?? '',
      email: userData['email'] ?? '',
      fullName: userData['full_name'] ?? '',
      phone: userData['phone'],
      role: UserRole.customer,
      status: UserStatus.active,
      isActive: true,
      isVerified: false,
      createdAt: DateTime.now(),
      profileImage: null,
    );

    // إضافة المستخدم الجديد للبيانات الوهمية
    MockData.mockUsers[userData['email']] = newUser;

    if (kDebugMode) {
      print('✅ [Mock] تم إنشاء المستخدم بنجاح: ${userData['email']}');
    }

    return TokenResponse(
      accessToken:
          'mock_token_${userData['email']}_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'mock_refresh_token_${userData['email']}',
      expiresIn: 86400,
      user: newUser,
    );
  }

  /// تحديث التوكن
  Future<TokenResponse> refreshToken() async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('🔄 [Mock] تحديث التوكن');
    }

    // في وضع Mock، نرجع توكن جديد بسيط
    final adminUser = MockData.mockUsers['admin@yaman-workshop.com']!;
    return TokenResponse(
      accessToken:
          'mock_token_refreshed_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'mock_refresh_token_refreshed',
      expiresIn: 86400,
      user: adminUser,
    );
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('👋 [Mock] تسجيل الخروج');
    }

    // لا يوجد إجراء حقيقي في وضع Mock
  }

  /// الحصول على بيانات المستخدم الحالي
  Future<UserModel> getCurrentUser() async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('👤 [Mock] جلب بيانات المستخدم الحالي');
    }

    // إرجاع المستخدم الافتراضي (مسؤول النظام)
    return MockData.mockUsers['admin@yaman-workshop.com']!;
  }

  /// الحصول على جميع المستخدمين
  Future<List<UserModel>> getAllUsers() async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('👥 [Mock] جلب جميع المستخدمين');
    }

    return MockData.mockUsers.values.toList();
  }

  /// الحصول على مستخدم بناءً على المعرف
  Future<UserModel> getUserById(int userId) async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('🔍 [Mock] جلب بيانات المستخدم رقم $userId');
    }

    try {
      final user = MockData.mockUsers.values.firstWhere((u) => u.id == userId);
      return user;
    } catch (e) {
      if (kDebugMode) {
        print('❌ [Mock] المستخدم غير موجود');
      }
      throw MockAuthException('المستخدم غير موجود');
    }
  }

  /// البحث عن مستخدمين
  Future<List<UserModel>> searchUsers(String query) async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('🔎 [Mock] البحث عن: $query');
    }

    return MockData.mockUsers.values
        .where(
          (user) =>
              user.username.toLowerCase().contains(query.toLowerCase()) ||
              user.email.toLowerCase().contains(query.toLowerCase()) ||
              user.fullName.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  /// تحديث بيانات المستخدم
  Future<UserModel> updateUser(
    int userId,
    Map<String, dynamic> updateData,
  ) async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('✏️ [Mock] تحديث بيانات المستخدم رقم $userId');
    }

    try {
      final user = MockData.mockUsers.values.firstWhere((u) => u.id == userId);

      // تحديث البيانات
      final updatedUser = UserModel(
        id: user.id,
        uuid: user.uuid,
        email: updateData['email'] ?? user.email,
        username: updateData['username'] ?? user.username,
        fullName: updateData['full_name'] ?? user.fullName,
        phone: updateData['phone'] ?? user.phone,
        address: updateData['address'] ?? user.address,
        role: user.role,
        status: user.status,
        isActive: updateData['is_active'] ?? user.isActive,
        isVerified: updateData['is_verified'] ?? user.isVerified,
        createdAt: user.createdAt,
        updatedAt: DateTime.now(),
        lastLogin: user.lastLogin,
        profileImage: updateData['profile_image'] ?? user.profileImage,
        notes: updateData['notes'] ?? user.notes,
      );

      // تحديث البيانات في المجموعة
      MockData.mockUsers[user.email] = updatedUser;

      if (kDebugMode) {
        print('✅ [Mock] تم تحديث بيانات المستخدم بنجاح');
      }

      return updatedUser;
    } catch (e) {
      if (kDebugMode) {
        print('❌ [Mock] فشل تحديث بيانات المستخدم');
      }
      throw MockAuthException('فشل تحديث بيانات المستخدم');
    }
  }

  /// حذف مستخدم
  Future<void> deleteUser(int userId) async {
    await Future.delayed(AppConfig.mockDelay);

    if (kDebugMode) {
      print('🗑️ [Mock] حذف المستخدم رقم $userId');
    }

    try {
      final userToDelete = MockData.mockUsers.values.firstWhere(
        (u) => u.id == userId,
      );
      MockData.mockUsers.remove(userToDelete.email);

      if (kDebugMode) {
        print('✅ [Mock] تم حذف المستخدم بنجاح');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ [Mock] فشل حذف المستخدم');
      }
      throw MockAuthException('فشل حذف المستخدم');
    }
  }
}

/// استثناء للمصادقة في وضع Mock
class MockAuthException implements Exception {
  final String message;

  MockAuthException(this.message);

  @override
  String toString() => message;
}
