import 'package:flutter/material.dart';
import 'services/auth_manager.dart';
import 'utils/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart'; // استيراد صفحة السبلاش

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SleepCalculatorApp());
}

class SleepCalculatorApp extends StatefulWidget {
  const SleepCalculatorApp({super.key});

  @override
  State<SleepCalculatorApp> createState() => _SleepCalculatorAppState();
}

class _SleepCalculatorAppState extends State<SleepCalculatorApp> {
  bool _isLoggedIn = false;
  bool _isLoading = true;
  String _currentUsername = "";

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  // دالة تهيئة التطبيق (تجمع بين الانتظار الجمالي وفحص البيانات)
  Future<void> _initializeApp() async {
    // نبدأ وقت الانتظار (مثلاً 3 ثواني للـ Splash Screen)
    final minSplashTime = Future.delayed(const Duration(seconds: 3));

    // وفي نفس الوقت نبدأ فحص تسجيل الدخول
    final authCheck = AuthManager.isLoggedIn();
    final userCheck = AuthManager.getUsername();

    // ننتظر انتهاء الاثنين معاً
    final results = await Future.wait([minSplashTime, authCheck, userCheck]);

    // النتائج تأتي بترتيب المصفوفة
    // [0] هو الـ delay (لا يرجع قيمة)
    // [1] هو حالة تسجيل الدخول
    // [2] هو اسم المستخدم

    final loggedIn = results[1] as bool;
    final username = (results[2] as String?) ?? 'User';

    if (mounted) {
      setState(() {
        _isLoggedIn = loggedIn;
        _currentUsername = username;
        _isLoading = false; // هذا سيخفي الـ Splash Screen ويعرض الصفحة التالية
      });
    }
  }

  void _handleLoginSuccess(String username) {
    setState(() {
      _isLoggedIn = true;
      _currentUsername = username;
    });
  }

  void _handleLogout() {
    AuthManager.logout().then((_) {
      setState(() {
        _isLoggedIn = false;
        _currentUsername = "";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SleepFlow Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(),
      // إذا كان التطبيق يحمل، اعرض صفحة السبلاش، وإلا اعرض الصفحة المناسبة
      home: _isLoading
          ? const SplashScreen()
          : _isLoggedIn
          ? HomeScreen(
        username: _currentUsername,
        onLogout: _handleLogout,
      )
          : LoginScreen(onLoginSuccess: _handleLoginSuccess),
    );
  }
}