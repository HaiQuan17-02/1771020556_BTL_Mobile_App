import 'package:flutter/material.dart';
import '../../repositories/auth_repository.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // Step: 0 = nhập email, 1 = nhập mã code, 2 = nhập mật khẩu mới, 3 = thành công
  int _step = 0;

  final _emailCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  final _authRepo = AuthRepository();

  bool _isLoading = false;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  String? _error;

  // Mã xác minh giả lập (Demo)
  final String _fakeCode = "123456";

  // ======= STEP 0: Gửi mã xác minh =======
  void _sendCode() async {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _error = "Vui lòng nhập một địa chỉ email hợp lệ.");
      return;
    }

    setState(() { _isLoading = true; _error = null; });
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) setState(() { _isLoading = false; _step = 1; });
  }

  // ======= STEP 1: Xác minh mã code =======
  void _verifyCode() {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) {
      setState(() => _error = "Vui lòng nhập mã xác minh.");
      return;
    }
    if (code != _fakeCode) {
      setState(() => _error = "Mã xác minh không đúng. (Demo: nhập 123456)");
      return;
    }
    setState(() { _error = null; _step = 2; });
  }

  // ======= STEP 2: Đặt mật khẩu mới =======
  void _resetPassword() async {
    final newPass = _newPassCtrl.text;
    final confirmPass = _confirmPassCtrl.text;

    if (newPass.isEmpty || newPass.length < 6) {
      setState(() => _error = "Mật khẩu mới phải có ít nhất 6 ký tự.");
      return;
    }
    if (newPass != confirmPass) {
      setState(() => _error = "Mật khẩu xác nhận không khớp.");
      return;
    }

    setState(() { _isLoading = true; _error = null; });

    try {
      await _authRepo.resetPassword(email: _emailCtrl.text.trim(), newPassword: newPass);
      if (mounted) setState(() { _isLoading = false; _step = 3; });
    } catch (e) {
      if (mounted) setState(() { _isLoading = false; _error = e.toString().replaceAll("Exception: ", ""); });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text("Đặt lại mật khẩu"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress indicator
              if (_step < 3) _buildStepIndicator(),
              const SizedBox(height: 20),

              if (_step == 0) _buildStepEmail(),
              if (_step == 1) _buildStepCode(),
              if (_step == 2) _buildStepNewPassword(),
              if (_step == 3) _buildStepSuccess(),
            ],
          ),
        ),
      ),
    );
  }

  // ======= PROGRESS DOTS =======
  Widget _buildStepIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final isActive = i <= _step;
        final isCurrent = i == _step;
        return Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isCurrent ? 32 : 12,
              height: 12,
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF58CC02) : const Color(0xFF2A3F4A),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            if (i < 2) Container(width: 20, height: 2, color: i < _step ? const Color(0xFF58CC02) : const Color(0xFF2A3F4A)),
          ],
        );
      }),
    );
  }

  // ======= STEP 0: Nhập Email =======
  Widget _buildStepEmail() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: const Color(0xFF1CB0F6).withOpacity(0.15), borderRadius: BorderRadius.circular(24)),
            child: const Icon(Icons.email_rounded, color: Color(0xFF1CB0F6), size: 40),
          ),
        ),
        const SizedBox(height: 24),
        const Text("Nhập email của bạn", textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 8),
        Text("Chúng tôi sẽ gửi mã xác minh 6 số đến email của bạn.", textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
        const SizedBox(height: 28),

        TextField(
          controller: _emailCtrl,
          style: const TextStyle(color: Colors.white),
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: "Email đã đăng ký", labelStyle: TextStyle(color: Color(0xFF5A7A8A)), prefixIcon: Icon(Icons.email_outlined, color: Color(0xFF1CB0F6)), hintText: "example@email.com"),
        ),

        _buildErrorBanner(),
        const SizedBox(height: 24),

        _buildActionButton(label: "GỬI MÃ XÁC MINH", onPressed: _sendCode, color: const Color(0xFF1CB0F6)),
        const SizedBox(height: 16),
        _buildBackToLogin(),
      ],
    );
  }

  // ======= STEP 1: Nhập mã Code =======
  Widget _buildStepCode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: const Color(0xFFFFC800).withOpacity(0.15), borderRadius: BorderRadius.circular(24)),
            child: const Icon(Icons.pin_rounded, color: Color(0xFFFFC800), size: 40),
          ),
        ),
        const SizedBox(height: 24),
        const Text("Nhập mã xác minh", textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(children: [
            TextSpan(text: "Mã 6 số đã được gửi đến\n", style: TextStyle(color: Colors.grey.shade500)),
            TextSpan(text: _emailCtrl.text.trim(), style: const TextStyle(color: Color(0xFF1CB0F6), fontWeight: FontWeight.w700)),
          ]),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 28),

        TextField(
          controller: _codeCtrl,
          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: 12),
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: InputDecoration(
            hintText: "• • • • • •",
            hintStyle: TextStyle(color: Colors.grey.shade700, letterSpacing: 8),
            counterText: "",
          ),
        ),

        _buildErrorBanner(),
        const SizedBox(height: 12),

        // Demo hint
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          decoration: BoxDecoration(color: const Color(0xFF1E2D35), borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.info_outline, color: Color(0xFFFFC800), size: 16),
              const SizedBox(width: 8),
              Text("Demo: nhập 123456", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 20),

        _buildActionButton(label: "XÁC MINH", onPressed: _verifyCode, color: const Color(0xFFFFC800), textColor: const Color(0xFF131F24)),
        const SizedBox(height: 12),

        TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Đã gửi lại mã xác minh!"), backgroundColor: Color(0xFF1CB0F6)));
          },
          child: const Text("Gửi lại mã", style: TextStyle(color: Color(0xFF1CB0F6), fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  // ======= STEP 2: Nhập mật khẩu mới =======
  Widget _buildStepNewPassword() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: const Color(0xFF58CC02).withOpacity(0.15), borderRadius: BorderRadius.circular(24)),
            child: const Icon(Icons.lock_reset_rounded, color: Color(0xFF58CC02), size: 40),
          ),
        ),
        const SizedBox(height: 24),
        const Text("Tạo mật khẩu mới", textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 8),
        Text("Nhập mật khẩu mới cho tài khoản của bạn.", textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
        const SizedBox(height: 28),

        TextField(
          controller: _newPassCtrl,
          obscureText: _obscureNew,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: "Mật khẩu mới", labelStyle: const TextStyle(color: Color(0xFF5A7A8A)),
            prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF58CC02)), hintText: "Tối thiểu 6 ký tự",
            suffixIcon: IconButton(icon: Icon(_obscureNew ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF5A7A8A)), onPressed: () => setState(() => _obscureNew = !_obscureNew)),
          ),
        ),
        const SizedBox(height: 16),

        TextField(
          controller: _confirmPassCtrl,
          obscureText: _obscureConfirm,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: "Xác nhận mật khẩu mới", labelStyle: const TextStyle(color: Color(0xFF5A7A8A)),
            prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF58CC02)), hintText: "Nhập lại mật khẩu mới",
            suffixIcon: IconButton(icon: Icon(_obscureConfirm ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF5A7A8A)), onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm)),
          ),
        ),

        _buildErrorBanner(),
        const SizedBox(height: 24),

        _buildActionButton(label: "ĐẶT LẠI MẬT KHẨU", onPressed: _resetPassword, color: const Color(0xFF58CC02)),
      ],
    );
  }

  // ======= STEP 3: Thành công =======
  Widget _buildStepSuccess() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),
        Center(
          child: Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF58CC02), Color(0xFF89E219)]),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [BoxShadow(color: const Color(0xFF58CC02).withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8))],
            ),
            child: const Icon(Icons.check_circle_rounded, color: Colors.white, size: 48),
          ),
        ),
        const SizedBox(height: 28),
        const Text("Đổi mật khẩu thành công! 🎉", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 12),
        Text("Mật khẩu của bạn đã được cập nhật.\nHãy đăng nhập bằng mật khẩu mới.", textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
        const SizedBox(height: 32),

        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("QUAY VỀ ĐĂNG NHẬP", style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.5)),
        ),
      ],
    );
  }

  // ======= SHARED WIDGETS =======
  Widget _buildErrorBanner() {
    if (_error == null) return const SizedBox.shrink();
    return Padding(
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
    );
  }

  Widget _buildActionButton({required String label, required VoidCallback onPressed, required Color color, Color textColor = Colors.white}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: textColor),
        child: _isLoading
          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
          : Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.5, color: textColor)),
      ),
    );
  }

  Widget _buildBackToLogin() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Nhớ mật khẩu rồi? ", style: TextStyle(color: Colors.grey.shade500)),
        GestureDetector(onTap: () => Navigator.pop(context), child: const Text("Đăng nhập", style: TextStyle(color: Color(0xFF58CC02), fontWeight: FontWeight.w700))),
      ],
    );
  }
}
