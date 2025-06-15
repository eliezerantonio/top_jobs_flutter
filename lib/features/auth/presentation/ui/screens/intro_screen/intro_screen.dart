import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:top_jobs_flutter/features/shared/helpers/helpers.dart';

import '../../../../../../configs/configs.dart';
import '../../../../../shared/components/components.dart';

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
              30.height,
              TextButton(
                onPressed: () => {context.push(signinScreen)},

                child: CustomText("Sign in"),
              ),

              30.height,
            ],
          ),
        ),
      ),
    );
  }
}
