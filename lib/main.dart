import 'package:flutter/material.dart';
import 'repositories/auth_repository.dart';
import 'repositories/streak_manager.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';
import 'theme_provider.dart';

void main() {
  runApp(const MagicEnglishApp());
}

class MagicEnglishApp extends StatefulWidget {
  const MagicEnglishApp({Key? key}) : super(key: key);

  static final themeProvider = ThemeProvider();
  static final authRepository = AuthRepository();

  @override
  State<MagicEnglishApp> createState() => _MagicEnglishAppState();
}

class _MagicEnglishAppState extends State<MagicEnglishApp> {
  @override
  void initState() {
    super.initState();
    MagicEnglishApp.themeProvider.addListener(() {
      setState(() {}); // rebuild khi theme thay đổi
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentTheme = MagicEnglishApp.themeProvider.themeMode;
    return MaterialApp(
      title: 'Magic English',
      theme: ThemeProvider.lightTheme,
      darkTheme: ThemeProvider.darkTheme,
      themeMode: currentTheme,
      home: AuthWrapper(
        key: ValueKey(currentTheme),
        authRepository: MagicEnglishApp.authRepository,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AuthWrapper extends StatefulWidget {
  final AuthRepository authRepository;
  const AuthWrapper({Key? key, required this.authRepository}) : super(key: key);

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  late final _restoredUser = widget.authRepository.tryRestoreSession();

  @override
  void initState() {
    super.initState();
    // Nếu có session đã lưu -> khôi phục profile vào StreakManager
    if (_restoredUser != null) {
      StreakManager().loadProfile(_restoredUser!.email, _restoredUser!.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: widget.authRepository.userStream,
      initialData: _restoredUser, // Khôi phục session ngay lập tức
      builder: (context, snapshot) {
        final user = snapshot.data;
        if (user == null) {
          return LoginScreen(authRepository: widget.authRepository);
        } else {
          // Load profile mỗi khi user thay đổi
          StreakManager().loadProfile(user.email, user.name);
          return HomeScreen(userId: user.uid, authRepository: widget.authRepository);
        }
      },
    );
  }
}
