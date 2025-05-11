import 'package:flutter/material.dart';

import '../../../../shared/components/components.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              CustomText("te.", fontSize: 150),
              Spacer(),
              FilledButton.icon(
                onPressed: () {},
                label: CustomText("Create an account"),
                icon: Icon(Icons.add_circle_outline_outlined),
              ),
              SizedBox(height: 30),
              TextButton(onPressed: () {}, child: CustomText("Sign in")),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
