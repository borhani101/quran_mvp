import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const QuranApp());
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      // اپ به طور کامل راست‌به‌چپ است
      textDirection: TextDirection.rtl,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'قرآن طبق تنزیل',
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
        // locale: const Locale('fa'), // می‌توانید فعال کنید در صورت نیاز
      ),
    );
  }
}
