import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:top_jobs_flutter/configs/configs.dart';

import '../../../../../shared/components/components.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) {
        context.push(introScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText("te.", fontSize: 150),

            CircularProgressIndicator.adaptive(),
          ],
        ),
      ),
    );
  }
}
