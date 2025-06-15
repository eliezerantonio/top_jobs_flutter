import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/auth/domain/helpers/register_params.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/authentication_provider.dart';
import 'package:top_jobs_flutter/features/auth/presentation/ui/helpers/validators.dart';
import 'package:top_jobs_flutter/features/shared/components/components.dart';
import 'package:top_jobs_flutter/features/shared/helpers/helpers.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final registerParams = RegisterParams(
    name: '',
    phone: '',
    email: '',
    password: '',
  );

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 26,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText("te.", fontSize: 90),
                CustomTextFormField(
                  label: "Fullname",
                  prefixIcon: Icon(Icons.person_outline),
                  onSaved: (name) => registerParams.name = name!,
                  validator: generalValidator,
                ),
                CustomTextFormField(
                  label: "E-mail",
                  prefixIcon: Icon(Icons.attach_email_outlined),
                  onSaved: (email) => registerParams.email = email!,
                  validator: emailValidator,
                ),
                CustomTextFormField(
                  label: "Phone",
                  prefixIcon: Icon(Icons.phone),
                  onSaved: (phone) => registerParams.phone = phone!,
                  validator: generalValidator,
                ),
                CustomTextFormField(
                  label: "Password",
                  prefixIcon: Icon(Icons.security_rounded),
                  onSaved: (password) => registerParams.password = password!,
                  validator: passwordValidator,
                ),
                CustomTextFormField(
                  label: "Confirm Password",
                  prefixIcon: Icon(Icons.security_rounded),

                  validator: (confirmPassword) {
                    _formKey.currentState!.save();
                    if (confirmPassword!.isEmpty) {
                      return "Cannot be empty";
                    }
                    if (registerParams.password != confirmPassword) {
                      return "Password cannot be different";
                    }
                    return null;
                  },
                ),

                2.height,
                FilledButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    _formKey.currentState!.save();

                    ref
                        .read(authenticationProvider.notifier)
                        .register(registerParams);
                  },
                  child:
                      ref.watch(authenticationProvider).value!.isLoading
                          ? CircularProgressIndicator()
                          : CustomText("Sign up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
