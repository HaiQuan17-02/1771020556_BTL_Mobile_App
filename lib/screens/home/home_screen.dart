import 'package:flutter/material.dart';
import '../../repositories/auth_repository.dart';
import '../../theme_provider.dart';
import 'news_screen.dart';
import 'dashboard_screen.dart';
import 'vocab_screen.dart';
import 'grammar_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userId;
  final AuthRepository authRepository;
  const HomeScreen({Key? key, required this.userId, required this.authRepository}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late final List<Widget> _pages = [
    const NewsScreen(),
    DashboardScreen(userId: widget.userId),
    VocabScreen(userId: widget.userId),
    GrammarScreen(userId: widget.userId),
    SettingsScreen(userId: widget.userId, authRepository: widget.authRepository),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/logo.png', width: 32, height: 32),
            ),
            const SizedBox(width: 12),
            const Text('Magic English', style: TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, size: 28),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Bạn chưa có thông báo mới nào"), backgroundColor: context.accentBlue));
                },
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: context.borderColor, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Trang chủ'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Tiến độ'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'Sổ tay'),
            BottomNavigationBarItem(icon: Icon(Icons.spellcheck_rounded), label: 'Sửa lỗi'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Cài đặt'),
          ],
        ),
      ),
    );
  }
}
