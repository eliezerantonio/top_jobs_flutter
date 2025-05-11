import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/shared/components/components.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText("te.", fontSize: 120),
              CustomTextFormField(
                label: "E-mail",
                prefixIcon: Icon(Icons.attach_email_outlined),
              ),
              CustomTextFormField(
                label: "Password",
                prefixIcon: Icon(Icons.security_rounded),
              ),
              TextButton(
                onPressed: () {},
                child: CustomText("Forgot the password?"),
              ),
              FilledButton(onPressed: () {}, child: CustomText("sign in")),
            ],
          ),
        ),
      ),
    );
  }
}
