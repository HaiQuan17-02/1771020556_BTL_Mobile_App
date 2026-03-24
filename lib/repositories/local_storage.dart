import 'dart:convert';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

/// Lưu trữ dữ liệu cục bộ trên trình duyệt (localStorage)
/// Dữ liệu tồn tại qua các lần F5 refresh
class LocalStorage {
  static String? get(String key) => html.window.localStorage[key];
  static void set(String key, String value) => html.window.localStorage[key] = value;
  static void remove(String key) => html.window.localStorage.remove(key);

  // ====== SESSION (Đăng nhập) ======
  static void saveSession(String email) => set('session_email', email);
  static String? getSession() => get('session_email');
  static void clearSession() => remove('session_email');

  // ====== THEME ======
  static void saveTheme(bool isDark) => set('theme_mode', isDark ? 'dark' : 'light');
  static bool? getTheme() {
    final v = get('theme_mode');
    if (v == null) return null;
    return v == 'dark';
  }

  // ====== USER PROFILE (Per-account) ======
  static void saveProfile(String email, {String? name, String? emoji, int? colorIndex}) {
    final key = 'profile_${email.toLowerCase()}';
    final existing = get(key);
    Map<String, dynamic> data = {};
    if (existing != null) {
      try { data = json.decode(existing); } catch (_) {}
    }
    if (name != null) data['name'] = name;
    if (emoji != null) data['emoji'] = emoji;
    if (colorIndex != null) data['colorIndex'] = colorIndex;
    set(key, json.encode(data));
  }

  static Map<String, dynamic>? getProfile(String email) {
    final raw = get('profile_${email.toLowerCase()}');
    if (raw == null) return null;
    try { return json.decode(raw); } catch (_) { return null; }
  }
}
