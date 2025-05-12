import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/configs/configs.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'te.',  
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(true),
      routerConfig: router,
    );
  }
}
