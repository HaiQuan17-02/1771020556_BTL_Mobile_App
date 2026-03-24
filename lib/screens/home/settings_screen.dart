import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../models/models.dart';
import '../../repositories/auth_repository.dart';
import '../../repositories/streak_manager.dart';
import '../../main.dart';
import '../../theme_provider.dart';
import '../auth/register_screen.dart';

class SettingsScreen extends StatefulWidget {
  final String userId;
  final AuthRepository authRepository;
  const SettingsScreen({Key? key, required this.userId, required this.authRepository}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final StreakManager _streakManager = StreakManager();
  bool _isNotificationsEnabled = true;
  bool _is2FAEnabled = false;
  String _phoneNumber = "+84 987 654 321";
  String? _mockEmail;

  // ====== CHANGE PHONE DIALOG ======
  void _showChangePhoneDialog(BuildContext context) {
    final phoneCtrl = TextEditingController();
    final otpCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Đổi Số Điện Thoại", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: phoneCtrl,
              style: TextStyle(color: context.textPrimary),
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Số điện thoại mới",
                labelStyle: TextStyle(color: context.textHint),
                prefixIcon: Icon(Icons.phone_android_rounded, color: context.accentGreen),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: otpCtrl,
              style: TextStyle(color: context.textPrimary),
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Mã OTP",
                labelStyle: TextStyle(color: context.textHint),
                prefixIcon: Icon(Icons.message_rounded, color: context.accentGreen),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
          ElevatedButton(
            onPressed: () {
              if (phoneCtrl.text.trim().isNotEmpty) {
                setState(() => _phoneNumber = phoneCtrl.text.trim());
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Đã cập nhật Số điện thoại!"), backgroundColor: context.accentGreen));
              }
              Navigator.pop(ctx);
            },
            child: const Text("Cập nhật", style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ====== CHANGE EMAIL DIALOG ======
  void _showChangeEmailDialog(BuildContext context) {
    final emailCtrl = TextEditingController();
    final codeCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    bool isLoading = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          return AlertDialog(
            backgroundColor: context.cardBg,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text("Đổi Email", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: emailCtrl,
                    style: TextStyle(color: context.textPrimary),
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Email mới",
                      labelStyle: TextStyle(color: context.textHint),
                      prefixIcon: Icon(Icons.email_outlined, color: context.accentBlue),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: codeCtrl,
                    style: TextStyle(color: context.textPrimary),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Mã xác nhận (Email cũ)",
                      labelStyle: TextStyle(color: context.textHint),
                      prefixIcon: Icon(Icons.mark_email_read_outlined, color: context.accentBlue),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: passCtrl,
                    style: TextStyle(color: context.textPrimary),
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Mật khẩu hiện tại",
                      labelStyle: TextStyle(color: context.textHint),
                      prefixIcon: Icon(Icons.lock_outline_rounded, color: context.accentBlue),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              if (!isLoading)
                TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
              ElevatedButton(
                onPressed: isLoading ? null : () async {
                  if (emailCtrl.text.isEmpty || codeCtrl.text.isEmpty || passCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text("Vui lòng điền đủ thông tin!"), backgroundColor: Colors.red));
                    return;
                  }
                  setDialogState(() => isLoading = true);
                  await Future.delayed(const Duration(seconds: 2)); // Simulate network request

                  if (mounted) {
                    setState(() => _mockEmail = emailCtrl.text.trim());
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Cập nhật Email thành công!"), backgroundColor: context.accentBlue));
                    Navigator.pop(ctx);
                  }
                },
                child: isLoading
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text("Tiếp theo", style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          );
        }
      ),
    );
  }

  // ====== CHANGE PASSWORD DIALOG ======
  void _showChangePasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Đổi Mật Khẩu", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                style: TextStyle(color: context.textPrimary),
                obscureText: true,
                decoration: InputDecoration(labelText: "Mật khẩu hiện tại", labelStyle: TextStyle(color: context.textHint), prefixIcon: Icon(Icons.lock_rounded, color: context.accentRed)),
              ),
              const SizedBox(height: 12),
              TextField(
                style: TextStyle(color: context.textPrimary),
                obscureText: true,
                decoration: InputDecoration(labelText: "Mật khẩu mới", labelStyle: TextStyle(color: context.textHint), prefixIcon: Icon(Icons.lock_outline_rounded, color: context.accentRed)),
              ),
              const SizedBox(height: 12),
              TextField(
                style: TextStyle(color: context.textPrimary),
                obscureText: true,
                decoration: InputDecoration(labelText: "Xác nhận mật khẩu mới", labelStyle: TextStyle(color: context.textHint), prefixIcon: Icon(Icons.check_circle_outline_rounded, color: context.accentRed)),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: context.accentRed),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Đổi mật khẩu thành công!"), backgroundColor: context.accentRed));
              Navigator.pop(ctx);
            },
            child: const Text("Đổi mật khẩu", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ====== 2FA SETUP DIALOGS ======
  void _show2FASetupDialog(BuildContext context) {
    int selectedMethod = 0; // 0 = Google Auth, 1 = SMS/Email
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          return AlertDialog(
            backgroundColor: context.cardBg,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text("Bật Xác thực 2 lớp (2FA)", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Chọn phương thức bảo mật:", style: TextStyle(color: context.textSecondary)),
                const SizedBox(height: 16),
                
                GestureDetector(
                  onTap: () => setDialogState(() => selectedMethod = 0),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: selectedMethod == 0 ? context.accentBlue.withOpacity(0.1) : Colors.transparent,
                      border: Border.all(color: selectedMethod == 0 ? context.accentBlue : context.borderColor),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.security_rounded, color: selectedMethod == 0 ? context.accentBlue : context.textHint),
                        const SizedBox(width: 12),
                        Expanded(child: Text("Google Authenticator", style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary))),
                        if (selectedMethod == 0) Icon(Icons.check_circle_rounded, color: context.accentBlue),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                GestureDetector(
                  onTap: () => setDialogState(() => selectedMethod = 1),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: selectedMethod == 1 ? context.accentGreen.withOpacity(0.1) : Colors.transparent,
                      border: Border.all(color: selectedMethod == 1 ? context.accentGreen : context.borderColor),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.textsms_outlined, color: selectedMethod == 1 ? context.accentGreen : context.textHint),
                        const SizedBox(width: 12),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Qua SMS & Email", style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                            Text("Nhận code về SĐT và Email cũ", style: TextStyle(fontSize: 12, color: context.textSecondary)),
                          ],
                        )),
                        if (selectedMethod == 1) Icon(Icons.check_circle_rounded, color: context.accentGreen),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: context.accentGreen),
                onPressed: () {
                  Navigator.pop(ctx);
                  _show2FAVerificationDialog(context, selectedMethod);
                },
                child: const Text("Tiếp tục", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ],
          );
        }
      ),
    );
  }

  void _show2FAVerificationDialog(BuildContext context, int method) {
    bool isLoading = false;
    final codeCtrl = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          return AlertDialog(
            backgroundColor: context.cardBg,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text("Xác minh thẻ Code", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  method == 0
                    ? "Nhập mã 6 số từ ứng dụng Google Authenticator."
                    : "Nhập mã đã được gửi về số điện thoại và email của bạn.",
                  style: TextStyle(color: context.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: codeCtrl,
                  style: TextStyle(color: context.textPrimary, fontSize: 24, letterSpacing: 8),
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 6,
                  decoration: InputDecoration(
                    hintText: "000000",
                    hintStyle: TextStyle(color: context.textHint),
                    counterText: "",
                  ),
                ),
              ],
            ),
            actions: [
              if (!isLoading) TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: context.accentGreen),
                onPressed: isLoading ? null : () async {
                  if (codeCtrl.text.length != 6) {
                    ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text("Vui lòng nhập đủ 6 số!"), backgroundColor: Colors.red));
                    return;
                  }
                  setDialogState(() => isLoading = true);
                  await Future.delayed(const Duration(seconds: 2));
                  if (mounted) {
                    setState(() => _is2FAEnabled = true);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Đã BẬT Xác thực 2 lớp (2FA)!"), backgroundColor: context.accentGreen));
                    Navigator.pop(ctx);
                  }
                },
                child: isLoading
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text("Xác nhận", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ],
          );
        }
      ),
    );
  }

  void _showDisable2FADialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Tắt Xác thực 2 lớp?", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
        content: Text("Bảo mật tài khoản sẽ giảm xuống. Bạn có thật sự muốn tắt không?", style: TextStyle(color: context.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: context.accentRed),
            onPressed: () {
              setState(() => _is2FAEnabled = false);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Đã TẮT Xác thực 2 lớp!"), backgroundColor: context.textSecondary));
              Navigator.pop(ctx);
            },
            child: const Text("Tắt 2FA", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ====== SWITCH ACCOUNT DIALOG ======
  void _showSwitchAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Chuyển đổi Tài khoản", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Chọn tài khoản muốn dùng:", style: TextStyle(color: context.textSecondary)),
            const SizedBox(height: 16),
            _accountItem(context, name: _streakManager.userName, email: _mockEmail ?? "admin@test.com", isCurrent: true),
            const SizedBox(height: 12),
            _accountItem(context, name: "Khách", email: "guest@example.com", isCurrent: false),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: context.cardBgElevated,
                foregroundColor: context.textPrimary,
                elevation: 0,
                side: BorderSide(color: context.borderColor),
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pop(ctx);
                widget.authRepository.signOut(); // Logout to add account
              },
              icon: Icon(Icons.add, color: context.textPrimary),
              label: const Text("Thêm tài khoản hiện có", style: TextStyle(fontWeight: FontWeight.w700)),
            )
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Đóng", style: TextStyle(color: context.textSecondary))),
        ],
      )
    );
  }

  Widget _accountItem(BuildContext context, {required String name, required String email, required bool isCurrent}) {
    return InkWell(
      onTap: () {
        if (!isCurrent) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Đang chuyển sang $name..."), backgroundColor: context.accentBlue));
          widget.authRepository.signOut(); // Simulating account switch by going back to login
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isCurrent ? context.accentBlue.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isCurrent ? context.accentBlue : context.borderColor),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: context.accentBlue, 
              child: Text(name.isNotEmpty ? name[0].toUpperCase() : "?", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(name, style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary)),
                   Text(email, style: TextStyle(fontSize: 12, color: context.textSecondary)),
                ],
              ),
            ),
            if (isCurrent) Icon(Icons.check_circle_rounded, color: context.accentBlue),
          ],
        ),
      ),
    );
  }

  // ====== EDIT NAME DIALOG ======
  void _showEditNameDialog(BuildContext context) {
    final ctrl = TextEditingController(text: _streakManager.userName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Đổi tên hiển thị", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
        content: TextField(
          controller: ctrl,
          style: TextStyle(color: context.textPrimary),
          autofocus: true,
          decoration: InputDecoration(
            labelText: "Tên mới",
            labelStyle: TextStyle(color: context.textHint),
            prefixIcon: Icon(Icons.edit_rounded, color: context.accentGreen),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                _streakManager.updateName(ctrl.text.trim());
                setState(() {});
              }
              Navigator.pop(ctx);
            },
            child: const Text("Lưu", style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ====== AVATAR PICKER DIALOG ======
  void _showAvatarPicker(BuildContext context) {
    int selectedColor = _streakManager.avatarColorIndex;
    String selectedEmoji = _streakManager.avatarEmoji;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setDialogState) {
        return AlertDialog(
          backgroundColor: context.cardBg,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text("Chọn Avatar", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Preview
                  Center(
                    child: Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: StreakManager.avatarGradients[selectedColor]),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [BoxShadow(color: StreakManager.avatarGradients[selectedColor][0].withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
                      ),
                      child: Center(child: Text(
                        selectedEmoji.isEmpty ? _streakManager.userName.substring(0, 1).toUpperCase() : selectedEmoji,
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white),
                      )),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Color picker
                  Text("Màu nền", style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary, fontSize: 14)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10, runSpacing: 10,
                    children: List.generate(StreakManager.avatarGradients.length, (i) {
                      final isSelected = i == selectedColor;
                      return GestureDetector(
                        onTap: () => setDialogState(() => selectedColor = i),
                        child: Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: StreakManager.avatarGradients[i]),
                            borderRadius: BorderRadius.circular(14),
                            border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
                            boxShadow: isSelected ? [BoxShadow(color: StreakManager.avatarGradients[i][0].withOpacity(0.5), blurRadius: 8)] : null,
                          ),
                          child: isSelected ? const Icon(Icons.check_rounded, color: Colors.white, size: 22) : null,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 18),

                  // Emoji picker
                  Text("Biểu tượng", style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary, fontSize: 14)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: StreakManager.avatarEmojis.map((emoji) {
                      final isSelected = emoji == selectedEmoji;
                      return GestureDetector(
                        onTap: () => setDialogState(() => selectedEmoji = emoji),
                        child: Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: isSelected ? context.accentGreen.withOpacity(0.2) : context.cardBgElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: isSelected ? Border.all(color: context.accentGreen, width: 2) : Border.all(color: context.borderColor),
                          ),
                          child: Center(child: Text(
                            emoji.isEmpty ? "Aa" : emoji,
                            style: TextStyle(fontSize: emoji.isEmpty ? 16 : 22, fontWeight: FontWeight.w700, color: emoji.isEmpty ? context.textSecondary : null),
                          )),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
            ElevatedButton(
              onPressed: () {
                _streakManager.updateAvatar(emoji: selectedEmoji, colorIndex: selectedColor);
                setState(() {});
                Navigator.pop(ctx);
              },
              child: const Text("Lưu", style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return StreamBuilder<User?>(
      stream: _streakManager.getUserStream(widget.userId),
      builder: (context, snapshot) {
        final user = snapshot.data;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====== PROFILE HEADER ======
              Center(
                child: Column(
                  children: [
                    // Avatar with edit button
                    Stack(
                      children: [
                        Container(
                          width: 90, height: 90,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: _streakManager.currentAvatarGradient),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [BoxShadow(color: _streakManager.currentAvatarGradient[0].withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
                          ),
                          child: Center(child: Text(
                            _streakManager.avatarEmoji.isEmpty
                              ? (user != null && user.name.isNotEmpty ? user.name.substring(0, 1).toUpperCase() : "?")
                              : _streakManager.avatarEmoji,
                            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.white),
                          )),
                        ),
                        // Edit avatar badge
                        Positioned(
                          bottom: 0, right: 0,
                          child: GestureDetector(
                            onTap: () => _showAvatarPicker(context),
                            child: Container(
                              width: 32, height: 32,
                              decoration: BoxDecoration(
                                color: context.accentBlue,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: context.bgPrimary, width: 3),
                              ),
                              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Name with edit icon
                    GestureDetector(
                      onTap: () => _showEditNameDialog(context),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(user?.name ?? "Người dùng", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: context.textPrimary)),
                          const SizedBox(width: 8),
                          Icon(Icons.edit_rounded, color: context.accentBlue, size: 18),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(user?.email ?? "", style: TextStyle(fontSize: 14, color: context.textSecondary)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(color: context.accentGreen.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.local_fire_department_rounded, color: context.accentOrange, size: 18),
                        const SizedBox(width: 4),
                        Text("Chuỗi ${user?.currentStreak ?? 0} ngày", style: TextStyle(color: context.accentGreen, fontWeight: FontWeight.w700, fontSize: 13)),
                      ]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // ====== THÔNG TIN TÀI KHOẢN ======
              _sectionTitle(context, "Tài khoản"),
              const SizedBox(height: 8),
              _infoCard(context, children: [
                // Editable name row
                InkWell(
                  onTap: () => _showEditNameDialog(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(children: [
                      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: context.accentGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: Icon(Icons.person_outline, color: context.accentGreen, size: 20)),
                      const SizedBox(width: 14),
                      Expanded(child: Text("Họ tên", style: TextStyle(color: context.textSecondary, fontSize: 14))),
                      Text(user?.name ?? "—", style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(width: 6),
                      Icon(Icons.chevron_right_rounded, color: context.textHint, size: 20),
                    ]),
                  ),
                ),
                 _divider(context),
                _infoRow(context, icon: Icons.calendar_today_outlined, label: "Ngày tham gia", value: user != null ? _formatDate(user.createdAt) : "—"),
                _divider(context),
                _infoRow(context, icon: Icons.menu_book_rounded, label: "Từ vựng đã học", value: "${user?.totalVocabLearned ?? 0}"),
                _divider(context),
                _infoRow(context, icon: Icons.emoji_events_rounded, label: "Kỷ lục streak", value: "${user?.longestStreak ?? 0} ngày", valueColor: context.accentYellow),
              ]),
              const SizedBox(height: 24),

              // ====== BẢO MẬT ======
              _sectionTitle(context, "Bảo mật"),
              const SizedBox(height: 8),
              _infoCard(context, children: [
                InkWell(
                  onTap: () => _showChangeEmailDialog(context),
                  borderRadius: BorderRadius.circular(12),
                  child: _settingRow(context, icon: Icons.email_outlined, iconBg: context.accentGreen.withOpacity(0.1), iconColor: context.accentGreen, label: "Email", trailing: _mockEmail ?? user?.email ?? "—", showChevron: true),
                ),
                _divider(context),
                InkWell(
                  onTap: () => _showChangePhoneDialog(context),
                  borderRadius: BorderRadius.circular(12),
                  child: _settingRow(context, icon: Icons.phone_android_rounded, iconBg: context.accentGreen.withOpacity(0.1), iconColor: context.accentGreen, label: "Số điện thoại", trailing: _phoneNumber, showChevron: true),
                ),
                _divider(context),
                InkWell(
                  onTap: () => _showChangePasswordDialog(context),
                  borderRadius: BorderRadius.circular(12),
                  child: _settingRow(context, icon: Icons.lock_outline_rounded, iconBg: context.accentRed.withOpacity(0.15), iconColor: context.accentRed, label: "Thay đổi mật khẩu", trailing: "", showChevron: true),
                ),
                _divider(context),
                InkWell(
                  onTap: () {
                    if (_is2FAEnabled) {
                      _showDisable2FADialog(context);
                    } else {
                      _show2FASetupDialog(context);
                    }
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: Row(
                      children: [
                        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: context.accentGreen.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                          child: Icon(Icons.security_rounded, color: context.accentGreen, size: 20)),
                        const SizedBox(width: 14),
                        Expanded(child: Text("Xác thực 2 lớp (2FA)", style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600))),
                        AbsorbPointer(
                          child: CupertinoSwitch(
                            value: _is2FAEnabled,
                            onChanged: (_) {}, // Handled by InkWell onTap
                            activeColor: context.accentGreen,
                          ),
                        ),
                      ]
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 24),

              // ====== CÀI ĐẶT ======
              _sectionTitle(context, "Cài đặt"),
              const SizedBox(height: 8),
              _infoCard(context, children: [
                // Theme Toggle
                InkWell(
                  onTap: () => MagicEnglishApp.themeProvider.toggleTheme(),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                    child: Row(children: [
                      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: context.accentYellow.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                        child: Icon(isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded, color: context.accentYellow, size: 20)),
                      const SizedBox(width: 14),
                      Expanded(child: Text("Giao diện", style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: context.cardBgElevated, borderRadius: BorderRadius.circular(20), border: Border.all(color: context.borderColor)),
                        child: Text(isDark ? "🌙 Tối" : "☀️ Sáng", style: TextStyle(color: context.textSecondary, fontWeight: FontWeight.w600, fontSize: 13)),
                      ),
                    ]),
                  ),
                ),
                _divider(context),

                _settingRow(context, icon: Icons.translate_rounded, iconBg: context.accentBlue.withOpacity(0.15), iconColor: context.accentBlue, label: "Ngôn ngữ", trailing: "Tiếng Việt"),
                _divider(context),
                _toggleRow(context, icon: Icons.notifications_outlined, iconBg: context.accentPurple.withOpacity(0.15), iconColor: context.accentPurple, label: "Thông báo", value: _isNotificationsEnabled, onChanged: (val) => setState(() => _isNotificationsEnabled = val)),
              ]),
              const SizedBox(height: 24),

              // ====== THÔNG TIN ỨNG DỤNG ======
              _sectionTitle(context, "Thông tin"),
              const SizedBox(height: 8),
              _infoCard(context, children: [
                _settingRow(context, icon: Icons.info_outline, iconBg: context.accentBlue.withOpacity(0.15), iconColor: context.accentBlue, label: "Phiên bản", trailing: "1.0.0 (Demo)"),
                _divider(context),
                InkWell(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                  borderRadius: BorderRadius.circular(12),
                  child: _settingRow(context, icon: Icons.shield_outlined, iconBg: context.accentGreen.withOpacity(0.15), iconColor: context.accentGreen, label: "Chính sách bảo mật", trailing: "→"),
                ),
              ]),
              const SizedBox(height: 24),

              // ====== CHUYỂN ĐỔI TÀI KHOẢN ======
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showSwitchAccountDialog(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: context.accentBlue, width: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  icon: Icon(Icons.swap_horiz_rounded, color: context.accentBlue),
                  label: Text("CHUYỂN ĐỔI TÀI KHOẢN", style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.5, color: context.accentBlue)),
                ),
              ),
              const SizedBox(height: 12),

              // ====== ĐĂNG XUẤT ======
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  style: ElevatedButton.styleFrom(backgroundColor: context.accentRed, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text("ĐĂNG XUẤT", style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.5, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(context: context, builder: (ctx) => AlertDialog(
      backgroundColor: context.cardBg, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text("Đăng xuất?", style: TextStyle(fontWeight: FontWeight.w800, color: context.textPrimary)),
      content: Text("Bạn có chắc muốn đăng xuất khỏi tài khoản?", style: TextStyle(color: context.textSecondary)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: context.accentRed),
          onPressed: () { Navigator.pop(ctx); widget.authRepository.signOut(); },
          child: const Text("Đăng xuất", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white))),
      ],
    ));
  }

  String _formatDate(int timestamp) {
    final d = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return "${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}";
  }

  Widget _sectionTitle(BuildContext context, String text) => Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: context.textPrimary));

  Widget _infoCard(BuildContext context, {required List<Widget> children}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(color: context.cardBg, borderRadius: BorderRadius.circular(20), border: Border.all(color: context.borderColor)),
    child: Column(children: children));

  Widget _divider(BuildContext context) => Divider(color: context.borderColor, height: 1);

  Widget _infoRow(BuildContext context, {required IconData icon, required String label, required String value, Color? valueColor}) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: context.accentGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: context.accentGreen, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: TextStyle(color: context.textSecondary, fontSize: 14))),
        Text(value, style: TextStyle(color: valueColor ?? context.textPrimary, fontWeight: FontWeight.w700, fontSize: 14)),
      ]));
  }

  Widget _settingRow(BuildContext context, {required IconData icon, required Color iconBg, required Color iconColor, required String label, required String trailing, bool showChevron = false}) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: iconColor, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600))),
        if (trailing.isNotEmpty) Text(trailing, style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w700, fontSize: 13)),
        if (showChevron) const SizedBox(width: 8),
        if (showChevron) Icon(Icons.chevron_right_rounded, color: context.textHint, size: 20),
      ]));
  }

  Widget _toggleRow(BuildContext context, {required IconData icon, required Color iconBg, required Color iconColor, required String label, required bool value, required ValueChanged<bool> onChanged}) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: iconColor, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600))),
        CupertinoSwitch(
          value: value,
          onChanged: onChanged,
          activeColor: context.accentGreen,
        ),
      ]));
  }
}
