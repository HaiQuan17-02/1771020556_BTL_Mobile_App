import 'package:flutter/material.dart';
import '../../repositories/auth_repository.dart';
import '../../main.dart';
import '../../theme_provider.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;
  const LoginScreen({Key? key, required this.authRepository}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController(text: "admin@test.com");
  final _passCtrl = TextEditingController(text: "123456");
  bool _isLoading = false;
  bool _obscurePass = true;
  String? _error;

  void _login() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      await widget.authRepository.signIn(email: _emailCtrl.text, password: _passCtrl.text);
    } catch (e) {
      setState(() => _error = e.toString().replaceAll("Exception: ", ""));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSocialLoginDialog(String provider, Color providerColor, IconData providerIcon) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        // Giả lập OAuth redirect: hiện loading rồi tự đăng nhập sau 2 giây
        Future.delayed(const Duration(seconds: 2), () async {
          if (!mounted) return;
          try {
            await widget.authRepository.signIn(email: 'admin@test.com', password: '123456');
            if (mounted && Navigator.canPop(ctx)) Navigator.pop(ctx);
          } catch (_) {
            if (mounted && Navigator.canPop(ctx)) Navigator.pop(ctx);
          }
        });

        return AlertDialog(
          backgroundColor: context.cardBg,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              // Provider icon
              Container(
                width: 64, height: 64,
                decoration: BoxDecoration(
                  color: provider == "Facebook" ? providerColor : (context.isDark ? Colors.white : const Color(0xFFF5F5F5)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(child: provider == "Google"
                  ? ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(colors: [Color(0xFF4285F4), Color(0xFFDB4437), Color(0xFFF4B400), Color(0xFF0F9D58)]).createShader(bounds),
                      child: const Text('G', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
                    )
                  : provider == "Facebook"
                    ? const Text('f', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white, fontFamily: 'serif'))
                    : Icon(Icons.apple, size: 36, color: context.isDark ? const Color(0xFF1A1A1A) : const Color(0xFF1A1A1A)),
                ),
              ),
              const SizedBox(height: 20),
              Text("Đang chuyển hướng đến\n$provider", textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.textPrimary, height: 1.4)),
              const SizedBox(height: 6),
              Text("Vui lòng cấp quyền truy cập cho Magic English", textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: context.textSecondary)),
              const SizedBox(height: 20),
              SizedBox(width: 36, height: 36, child: CircularProgressIndicator(color: providerColor, strokeWidth: 3)),
              const SizedBox(height: 16),
              Text("Đang xác thực...", style: TextStyle(fontSize: 12, color: context.textHint)),
              const SizedBox(height: 4),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Theme toggle button (top right)
            Positioned(
              top: 12, right: 12,
              child: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E2D35) : const Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    size: 22,
                    color: isDark ? const Color(0xFFFFC800) : const Color(0xFF5A7A8A),
                  ),
                ),
                onPressed: () => MagicEnglishApp.themeProvider.toggleTheme(),
              ),
            ),

            // Main content
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(borderRadius: BorderRadius.circular(28), child: Image.asset('assets/images/logo.png', width: 110, height: 110)),
                    const SizedBox(height: 24),
                    Text("Magic English", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: context.textPrimary, letterSpacing: 1)),
                    const SizedBox(height: 8),
                    Text("Học tiếng Anh thông minh với AI", style: TextStyle(fontSize: 14, color: context.textSecondary)),
                    const SizedBox(height: 40),

                    TextField(controller: _emailCtrl, style: TextStyle(color: context.textPrimary), keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(labelText: "Email", labelStyle: TextStyle(color: context.textHint), prefixIcon: Icon(Icons.email_outlined, color: context.accentGreen))),
                    const SizedBox(height: 16),

                    TextField(controller: _passCtrl, obscureText: _obscurePass, style: TextStyle(color: context.textPrimary),
                      decoration: InputDecoration(labelText: "Mật khẩu", labelStyle: TextStyle(color: context.textHint), prefixIcon: Icon(Icons.lock_outline, color: context.accentGreen),
                        suffixIcon: IconButton(icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility, color: context.textHint), onPressed: () => setState(() => _obscurePass = !_obscurePass)))),
                    const SizedBox(height: 4),

                    Align(alignment: Alignment.centerRight, child: TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
                      child: Text("Quên mật khẩu?", style: TextStyle(color: context.accentBlue, fontWeight: FontWeight.w600, fontSize: 13)))),

                    if (_error != null) Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: context.accentRed.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                        child: Row(children: [Icon(Icons.error_outline, color: context.accentRed, size: 20), const SizedBox(width: 8), Expanded(child: Text(_error!, style: TextStyle(color: context.accentRed, fontSize: 13)))]))),

                    SizedBox(width: double.infinity, child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: context.accentGreen.withOpacity(0.5), blurRadius: 12, offset: const Offset(0, 4))]),
                      child: ElevatedButton(onPressed: _isLoading ? null : _login,
                        child: _isLoading ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                          : const Text("ĐĂNG NHẬP", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1))))),
                    const SizedBox(height: 24),

                    Row(children: [
                      Expanded(child: Divider(color: context.borderColor)),
                      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text("hoặc tiếp tục với", style: TextStyle(color: context.textSecondary, fontSize: 13))),
                      Expanded(child: Divider(color: context.borderColor)),
                    ]),
                    const SizedBox(height: 20),

                    // Compact Social Login Icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Google
                        _socialCircle(
                          onTap: () => _showSocialLoginDialog("Google", const Color(0xFFDB4437), Icons.g_mobiledata_rounded),
                          child: Container(
                            width: 56, height: 56,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: context.borderColor),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
                            ),
                            child: Center(
                              child: ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [Color(0xFF4285F4), Color(0xFFDB4437), Color(0xFFF4B400), Color(0xFF0F9D58)],
                                  stops: [0.0, 0.33, 0.66, 1.0],
                                ).createShader(bounds),
                                child: const Text('G', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Facebook
                        _socialCircle(
                          onTap: () => _showSocialLoginDialog("Facebook", const Color(0xFF1877F2), Icons.facebook_rounded),
                          child: Container(
                            width: 56, height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1877F2),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: const Color(0xFF1877F2).withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 2))],
                            ),
                            child: const Center(
                              child: Text('f', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white, fontFamily: 'serif')),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Apple
                        _socialCircle(
                          onTap: () => _showSocialLoginDialog("Apple", Colors.grey.shade300, Icons.apple),
                          child: Container(
                            width: 56, height: 56,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white : const Color(0xFF1A1A1A),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 2))],
                            ),
                            child: Icon(Icons.apple, color: isDark ? const Color(0xFF1A1A1A) : Colors.white, size: 30),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    SizedBox(width: double.infinity, child: OutlinedButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen(authRepository: widget.authRepository))),
                      style: OutlinedButton.styleFrom(side: BorderSide(color: context.accentGreen, width: 2), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                      child: Text("TẠO TÀI KHOẢN MỚI", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1, color: context.accentGreen)))),
                    const SizedBox(height: 20),

                    Container(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      decoration: BoxDecoration(color: context.cardBg, borderRadius: BorderRadius.circular(12)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.info_outline, color: context.accentYellow, size: 16), const SizedBox(width: 8),
                        Text("Demo: admin@test.com / 123456", style: TextStyle(color: context.textSecondary, fontSize: 12))])),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialCircle({required Widget child, required VoidCallback onTap}) {
    return InkWell(borderRadius: BorderRadius.circular(16), onTap: onTap, child: child);
  }
}
