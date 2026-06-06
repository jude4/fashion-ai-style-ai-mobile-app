import 'package:flutter/material.dart';

import 'features/onboarding/screens/splash_screen.dart';

class StyleAiApp extends StatelessWidget {
  const StyleAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StyleAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF131313),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE9C349),
          secondary: Color(0xFF8247B9),
          surface: Color(0xFF131313),
          error: Color(0xFFFFB4AB),
        ),
        fontFamily: 'Plus Jakarta Sans',
      ),
      home: const SplashScreen(),
    );
  }
}
