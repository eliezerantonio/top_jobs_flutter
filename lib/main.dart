import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/configs/configs.dart';
import 'package:top_jobs_flutter/features/auth/ui/screens/signup_screen/signup_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'te.',  
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(true),
      home: SignupScreen(),
    );
  }
}
