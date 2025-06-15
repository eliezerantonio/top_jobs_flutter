import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/shared/components/components.dart';
import 'package:top_jobs_flutter/features/shared/helpers/helpers.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing: 26,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText("te.", fontSize: 90),
              CustomTextFormField(
                label: "Fullname",
                prefixIcon: Icon(Icons.person_outline),
              ),
              CustomTextFormField(
                label: "E-mail",
                prefixIcon: Icon(Icons.attach_email_outlined),
              ),
              CustomTextFormField(
                label: "Phone",
                prefixIcon: Icon(Icons.phone),
              ),
              CustomTextFormField(
                label: "Password",
                prefixIcon: Icon(Icons.security_rounded),
              ),
              CustomTextFormField(
                label: "Confirm Password",
                prefixIcon: Icon(Icons.security_rounded),
              ),
              2.height,
              FilledButton(onPressed: () {}, child: CustomText("Sign up")),
            ],
          ),
        ),
      ),
    );
  }
}
