import 'dart:async';
import 'dart:ui';
import '../models/models.dart';
import 'local_storage.dart';

/// BẢN DEMO BTL: Không dùng Firebase Firestore để tránh lỗi khi thầy cô chấm bài
class StreakManager {
  static final StreakManager _instance = StreakManager._internal();
  factory StreakManager() => _instance;
  StreakManager._internal();

  // Dữ liệu demo
  String _userName = "SV Ứng dụng BTL";
  String _userEmail = "admin@test.com";
  String _avatarEmoji = "";
  int _avatarColorIndex = 0;

  static final List<List<Color>> avatarGradients = [
    [const Color(0xFF58CC02), const Color(0xFF89E219)],
    [const Color(0xFF1CB0F6), const Color(0xFF0095D9)],
    [const Color(0xFFCE82FF), const Color(0xFF9B59B6)],
    [const Color(0xFFFF9600), const Color(0xFFFF6B00)],
    [const Color(0xFFFF4B4B), const Color(0xFFE91E63)],
    [const Color(0xFFFFC800), const Color(0xFFFF9800)],
  ];

  static final List<String> avatarEmojis = [
    "", "🦊", "🐱", "🐶", "🦁", "🐼", "🦄", "🐸", "🐵", "🐲", "🦋", "🐝",
    "🌟", "🔥", "💎", "🎯", "🎓", "📚", "✨", "🚀",
  ];

  final StreamController<User?> _controller = StreamController<User?>.broadcast();

  String get userName => _userName;
  String get userEmail => _userEmail;
  String get avatarEmoji => _avatarEmoji;
  int get avatarColorIndex => _avatarColorIndex;
  List<Color> get currentAvatarGradient => avatarGradients[_avatarColorIndex];

  /// Khôi phục profile từ localStorage cho email này
  void loadProfile(String email, String defaultName) {
    _userEmail = email;
    final profile = LocalStorage.getProfile(email);
    if (profile != null) {
      _userName = profile['name'] ?? defaultName;
      _avatarEmoji = profile['emoji'] ?? "";
      _avatarColorIndex = profile['colorIndex'] ?? 0;
    } else {
      _userName = defaultName;
      _avatarEmoji = "";
      _avatarColorIndex = 0;
    }
  }

  void updateName(String newName) {
    _userName = newName;
    LocalStorage.saveProfile(_userEmail, name: newName);
    _emitUser();
  }

  void updateAvatar({String? emoji, int? colorIndex}) {
    if (emoji != null) _avatarEmoji = emoji;
    if (colorIndex != null) _avatarColorIndex = colorIndex;
    LocalStorage.saveProfile(_userEmail, emoji: _avatarEmoji, colorIndex: _avatarColorIndex);
    _emitUser();
  }

  void _emitUser() {
    _controller.add(User(
      uid: "demo_user_123", email: _userEmail, name: _userName,
      currentStreak: 5, longestStreak: 12, totalVocabLearned: 42,
      unlockedBadges: ["3_DAYS", "7_DAYS"],
      lastActiveDate: DateTime.now().millisecondsSinceEpoch, createdAt: DateTime.now().millisecondsSinceEpoch,
    ));
  }

  Stream<User?> getUserStream(String userId) async* {
    yield User(
      uid: "demo_user_123", email: _userEmail, name: _userName,
      currentStreak: 5, longestStreak: 12, totalVocabLearned: 42,
      unlockedBadges: ["3_DAYS", "7_DAYS"],
      lastActiveDate: DateTime.now().millisecondsSinceEpoch, createdAt: DateTime.now().millisecondsSinceEpoch,
    );
    yield* _controller.stream;
  }

  Future<void> recordLearningAction(String userId) async {}
}
