import 'package:flutter/material.dart';
import '../../repositories/auth_repository.dart';
import '../../theme_provider.dart';

class RegisterScreen extends StatefulWidget {
  final AuthRepository authRepository;
  const RegisterScreen({Key? key, required this.authRepository}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameCtrl = TextEditingController();  // Họ
  final _firstNameCtrl = TextEditingController(); // Tên
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  bool _isLoading = false;
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _agreedToPolicies = false;
  String? _error;

  void _register() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreedToPolicies) {
      setState(() => _error = "Bạn cần đồng ý với Điều khoản sử dụng và Chính sách bảo mật.");
      return;
    }

    setState(() { _isLoading = true; _error = null; });
    try {
      final fullName = "${_lastNameCtrl.text.trim()} ${_firstNameCtrl.text.trim()}";
      await widget.authRepository.signUp(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
        name: fullName,
      );
      // signUp auto-logs in, AuthWrapper navigates to HomeScreen
      if (mounted) Navigator.pop(context);
    } catch (e) {
      setState(() => _error = e.toString().replaceAll("Exception: ", ""));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text("Tạo tài khoản"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                Text("Chào mừng bạn! 👋", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: context.textPrimary)),
                const SizedBox(height: 4),
                Text("Tạo tài khoản để bắt đầu hành trình học Tiếng Anh", style: TextStyle(fontSize: 14, color: context.textSecondary)),
                const SizedBox(height: 32),

                // Họ + Tên (2 ô tách biệt)
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _lastNameCtrl,
                        style: TextStyle(color: context.textPrimary),
                        decoration: InputDecoration(
                          labelText: "Họ",
                          labelStyle: TextStyle(color: context.textHint),
                          prefixIcon: Icon(Icons.person_outline_rounded, color: context.accentGreen),
                          hintText: "Nguyễn",
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) return "Nhập họ";
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _firstNameCtrl,
                        style: TextStyle(color: context.textPrimary),
                        decoration: InputDecoration(
                          labelText: "Tên",
                          labelStyle: TextStyle(color: context.textHint),
                          prefixIcon: Icon(Icons.badge_outlined, color: context.accentGreen),
                          hintText: "Văn A",
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) return "Nhập tên";
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Email
                TextFormField(
                  controller: _emailCtrl,
                  style: TextStyle(color: context.textPrimary),
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: "Email",
                    labelStyle: TextStyle(color: context.textHint),
                    prefixIcon: Icon(Icons.email_outlined, color: context.accentGreen),
                    hintText: "example@email.com",
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) return "Vui lòng nhập email";
                    if (!val.contains('@') || !val.contains('.')) return "Email không hợp lệ";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password
                TextFormField(
                  controller: _passCtrl,
                  obscureText: _obscurePass,
                  style: TextStyle(color: context.textPrimary),
                  decoration: InputDecoration(
                    labelText: "Mật khẩu",
                    labelStyle: TextStyle(color: context.textHint),
                    prefixIcon: Icon(Icons.lock_outline, color: context.accentGreen),
                    hintText: "Tối thiểu 6 ký tự",
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility, color: context.textHint),
                      onPressed: () => setState(() => _obscurePass = !_obscurePass),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) return "Vui lòng nhập mật khẩu";
                    if (val.length < 6) return "Mật khẩu phải có ít nhất 6 ký tự";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Confirm Password
                TextFormField(
                  controller: _confirmPassCtrl,
                  obscureText: _obscureConfirm,
                  style: TextStyle(color: context.textPrimary),
                  decoration: InputDecoration(
                    labelText: "Xác nhận mật khẩu",
                    labelStyle: TextStyle(color: context.textHint),
                    prefixIcon: Icon(Icons.lock_outline, color: context.accentGreen),
                    hintText: "Nhập lại mật khẩu",
                    suffixIcon: IconButton(
                      icon: Icon(_obscureConfirm ? Icons.visibility_off : Icons.visibility, color: context.textHint),
                      onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) return "Vui lòng xác nhận mật khẩu";
                    if (val != _passCtrl.text) return "Mật khẩu không khớp";
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Policy Checkbox
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 24, height: 24,
                      child: Checkbox(
                        value: _agreedToPolicies,
                        onChanged: (val) => setState(() => _agreedToPolicies = val ?? false),
                        activeColor: context.accentGreen,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        side: BorderSide(color: context.textHint),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _agreedToPolicies = !_agreedToPolicies),
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(fontSize: 13, color: context.textSecondary),
                            children: [
                              const TextSpan(text: "Tôi đồng ý với "),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                                  child: const Text("Điều khoản sử dụng", style: TextStyle(fontSize: 13, color: Color(0xFF1CB0F6), fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
                                ),
                              ),
                              const TextSpan(text: " và "),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                                  child: const Text("Chính sách bảo mật", style: TextStyle(fontSize: 13, color: Color(0xFF1CB0F6), fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                if (_error != null) Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFFFF4B4B).withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      const Icon(Icons.error_outline, color: Color(0xFFFF4B4B), size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text(_error!, style: const TextStyle(color: Color(0xFFFF4B4B), fontSize: 13))),
                    ]),
                  ),
                ),

                const SizedBox(height: 24),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: const Color(0xFF58CC02).withOpacity(0.5), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _register,
                    child: _isLoading
                      ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                      : const Text("TẠO TÀI KHOẢN", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1)),
                  ),
                ),
                const SizedBox(height: 20),

                // Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey.shade700)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text("hoặc đăng ký với", style: TextStyle(color: Colors.grey.shade600, fontSize: 13))),
                    Expanded(child: Divider(color: Colors.grey.shade700)),
                  ],
                ),
                const SizedBox(height: 16),

                // Social Signup Buttons
                Row(
                  children: [
                    Expanded(child: _socialBtn("Google", const Text('G', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFFDB4437))), Colors.white, const Color(0xFF131F24))),
                    const SizedBox(width: 10),
                    Expanded(child: _socialBtn("Facebook", const Text('f', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white, fontFamily: 'serif')), const Color(0xFF1877F2), Colors.white)),
                    const SizedBox(width: 10),
                    Expanded(child: _socialBtn("Apple", const Icon(Icons.apple, color: Color(0xFF131F24), size: 20), Colors.white, const Color(0xFF131F24))),
                  ],
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Đã có tài khoản? ", style: TextStyle(color: Colors.grey.shade500)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text("Đăng nhập", style: TextStyle(color: Color(0xFF1CB0F6), fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialBtn(String label, Widget icon, Color bg, Color textColor) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) {
            // Giả lập OAuth: loading 2 giây → thành công → vào app
            Future.delayed(const Duration(seconds: 2), () async {
              if (!mounted) return;
              try {
                await widget.authRepository.signUp(
                  email: '${label.toLowerCase()}@demo.com',
                  password: '123456',
                  name: 'User $label',
                );
              } catch (_) {
                // Nếu đã đăng ký rồi thì đăng nhập luôn
                try {
                  await widget.authRepository.signIn(
                    email: '${label.toLowerCase()}@demo.com',
                    password: '123456',
                  );
                } catch (_) {}
              }
              if (mounted && Navigator.canPop(ctx)) Navigator.pop(ctx);
              if (mounted) Navigator.pop(context); // Quay về login (đã auto navigate)
            });

            return AlertDialog(
              backgroundColor: Theme.of(context).cardTheme.color,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(
                      color: bg, borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: icon),
                  ),
                  const SizedBox(height: 20),
                  Text("Đang đăng ký qua\n$label", textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.4)),
                  const SizedBox(height: 6),
                  Text("Vui lòng cấp quyền truy cập cho Magic English", textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
                  const SizedBox(height: 20),
                  SizedBox(width: 36, height: 36, child: CircularProgressIndicator(
                    color: bg == Colors.white ? const Color(0xFF58CC02) : bg, strokeWidth: 3)),
                  const SizedBox(height: 16),
                  Text("Đang xác thực...", style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                  const SizedBox(height: 4),
                ],
              ),
            );
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: bg == Colors.white ? const Color(0xFF2A3F4A) : bg)),
        child: Column(children: [icon, const SizedBox(height: 4), Text(label, style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.w600))]),
      ),
    );
  }
}

// ========== PRIVACY POLICY SCREEN ==========
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text("Chính sách & Điều khoản"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("1. Điều khoản Sử dụng"),
            _sectionBody(
              "Bằng việc sử dụng ứng dụng Magic English, bạn đồng ý tuân thủ các điều khoản sau:\n\n"
              "• Bạn phải từ 13 tuổi trở lên để sử dụng ứng dụng.\n"
              "• Tài khoản được tạo là duy nhất và cá nhân; nghiêm cấm chia sẻ tài khoản.\n"
              "• Nghiêm cấm sử dụng ứng dụng cho mục đích thương mại trái phép.\n"
              "• Người dùng chịu trách nhiệm bảo mật mật khẩu và thông tin đăng nhập.\n"
              "• Chúng tôi có quyền tạm ngưng hoặc chấm dứt tài khoản vi phạm mà không cần thông báo trước."
            ),
            const SizedBox(height: 24),
            _sectionTitle("2. Chính sách Bảo mật Dữ liệu"),
            _sectionBody(
              "Magic English cam kết bảo vệ quyền riêng tư của bạn:\n\n"
              "• Thông tin thu thập: Họ tên, email, dữ liệu học tập (từ vựng, điểm ngữ pháp, streak).\n"
              "• Mục đích sử dụng: Cá nhân hoá trải nghiệm học, thống kê tiến độ, cải thiện sản phẩm.\n"
              "• Lưu trữ: Dữ liệu được mã hoá và lưu trữ trên hệ thống đám mây an toàn.\n"
              "• Chia sẻ: Chúng tôi KHÔNG bán hay chia sẻ dữ liệu cá nhân cho bên thứ ba.\n"
              "• Quyền của bạn: Bạn có quyền yêu cầu xoá tài khoản và toàn bộ dữ liệu bất kỳ lúc nào."
            ),
            const SizedBox(height: 24),
            _sectionTitle("3. Quyền Sở hữu Trí tuệ"),
            _sectionBody(
              "• Toàn bộ nội dung, giao diện, mã nguồn ứng dụng thuộc quyền sở hữu của đội phát triển Magic English.\n"
              "• Nội dung do AI tạo ra mang tính chất tham khảo, không thay thế tư vấn chuyên gia.\n"
              "• Nghiêm cấm sao chép, phân phối hoặc sửa đổi ứng dụng mà không có sự đồng ý bằng văn bản."
            ),
            const SizedBox(height: 24),
            _sectionTitle("4. Giới hạn Trách nhiệm"),
            _sectionBody(
              "• Ứng dụng được cung cấp trong trạng thái \"nguyên trạng\" (as-is).\n"
              "• Chúng tôi không đảm bảo tính chính xác tuyệt đối của kết quả AI.\n"
              "• Không chịu trách nhiệm cho thiệt hại phát sinh từ việc sử dụng ứng dụng.\n"
              "• Dịch vụ có thể bị gián đoạn do bảo trì hệ thống định kỳ."
            ),
            const SizedBox(height: 24),
            _sectionTitle("5. Liên hệ"),
            _sectionBody(
              "Nếu có bất kỳ thắc mắc nào, vui lòng liên hệ:\n\n"
              "📧 Email: support@magicenglish.app\n"
              "📞 Hotline: 1900-xxxx-xx\n"
              "🌐 Website: https://magicenglish.app\n\n"
              "© 2024-2026 Magic English. Bảo lưu mọi quyền."
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Đã đọc và Hiểu", style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF58CC02))),
  );

  static Widget _sectionBody(String text) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: const Color(0xFF1E2D35), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF2A3F4A))),
    child: Text(text, style: TextStyle(fontSize: 14, color: Colors.grey.shade400, height: 1.6)),
  );
}
