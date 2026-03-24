import 'dart:async';
import '../models/models.dart';
import 'local_storage.dart';

/// BẢN DEMO BTL: Giả lập Hệ thống Đăng nhập / Đăng xuất / Đăng ký
class AuthRepository {
  final StreamController<User?> _userController = StreamController<User?>.broadcast();

  // Lưu danh sách tài khoản đã đăng ký (Demo trên RAM)
  static final Map<String, Map<String, String>> _registeredAccounts = {
    'admin@test.com': {'password': '123456', 'name': 'Giảng viên chấm thi'},
  };

  Stream<User?> get userStream => _userController.stream;

  /// Kiểm tra phiên đăng nhập từ localStorage khi mở app
  User? tryRestoreSession() {
    final savedEmail = LocalStorage.getSession();
    if (savedEmail == null) return null;

    final account = _registeredAccounts[savedEmail.toLowerCase()];
    if (account == null) return null;

    // Khôi phục tên từ profile đã lưu
    final profile = LocalStorage.getProfile(savedEmail);
    final displayName = profile?['name'] ?? account['name'] ?? 'Người dùng';

    final u = _buildUser(email: savedEmail, name: displayName);
    // Emit vào stream để các màn hình nhận được
    Future.microtask(() => _userController.add(u));
    return u;
  }

  Future<User?> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    if (_registeredAccounts.containsKey(email.toLowerCase())) {
      throw Exception('Email "$email" đã được sử dụng. Vui lòng dùng email khác.');
    }

    _registeredAccounts[email.toLowerCase()] = {'password': password, 'name': name};

    // Lưu profile và session
    LocalStorage.saveProfile(email, name: name);
    LocalStorage.saveSession(email.toLowerCase());

    final u = _buildUser(email: email, name: name);
    _userController.add(u);
    return u;
  }

  Future<User?> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final account = _registeredAccounts[email.toLowerCase()];
    if (account == null) {
      throw Exception('Email "$email" chưa được đăng ký. Hãy tạo tài khoản trước.');
    }
    if (account['password'] != password) {
      throw Exception('Mật khẩu không chính xác. Vui lòng thử lại hoặc đặt lại mật khẩu.');
    }

    // Lưu session
    LocalStorage.saveSession(email.toLowerCase());

    // Khôi phục tên từ profile đã lưu
    final profile = LocalStorage.getProfile(email);
    final displayName = profile?['name'] ?? account['name'] ?? 'Người dùng';

    final u = _buildUser(email: email, name: displayName);
    _userController.add(u);
    return u;
  }

  Future<bool> resetPassword({required String email, required String newPassword}) async {
    await Future.delayed(const Duration(seconds: 1));
    final account = _registeredAccounts[email.toLowerCase()];
    if (account == null) {
      throw Exception('Email "$email" chưa được đăng ký trong hệ thống.');
    }
    _registeredAccounts[email.toLowerCase()]!['password'] = newPassword;
    return true;
  }

  Future<void> signOut() async {
    LocalStorage.clearSession();
    _userController.add(null);
  }

  User _buildUser({required String email, required String name}) {
    return User(
      uid: "demo_${email.hashCode.abs()}",
      email: email,
      name: name,
      currentStreak: 5, longestStreak: 12, totalVocabLearned: 42,
      unlockedBadges: ["3_DAYS", "7_DAYS"],
      lastActiveDate: DateTime.now().millisecondsSinceEpoch,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );
  }
}
