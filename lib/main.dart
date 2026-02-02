import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'providers/quiz_provider.dart';

void main() {
  runApp(const SantaLuziaApp());
}

class SantaLuziaApp extends StatelessWidget {
  const SantaLuziaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => QuizProvider())],
      child: MaterialApp(
        title: 'Mandamentos Santa Luzia',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
