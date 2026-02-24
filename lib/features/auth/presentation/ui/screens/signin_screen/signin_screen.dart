import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/auth/domain/helpers/authentication_param.dart';
import 'package:top_jobs_flutter/features/auth/presentation/providers/authentication_provider.dart';
import 'package:top_jobs_flutter/features/shared/components/components.dart';

import '../../helpers/helpers.dart';

class SigninScreen extends ConsumerStatefulWidget {
  const SigninScreen({super.key});

  @override
  ConsumerState<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends ConsumerState<SigninScreen> {
  final _formKey = GlobalKey<FormState>();

  final loginParams = AuthenticationParam(
    email: "eliezer.user@gmail.com",
    secret: "eliezerF123",
  );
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
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText("te.", fontSize: 120),
                CustomTextFormField(
                  label: "E-mail",
                  prefixIcon: Icon(Icons.attach_email_outlined),
                  onSaved: (email) => loginParams.email = email!,
                  validator: emailValidator,
                ),
                CustomTextFormField(
                  label: "Password",
                  prefixIcon: Icon(Icons.security_rounded),
                  onSaved: (password) => loginParams.secret = password!,
                  validator: passwordValidator,
                ),
                TextButton(
                  onPressed: () {},
                  child: CustomText("Forgot the password?"),
                ),
                FilledButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;

                    _formKey.currentState!.save();
                    ref
                        .read(authenticationProvider.notifier)
                        .login(loginParams);
                  },
                  child:
                      ref.watch(authenticationProvider).value!.isLoading
                          ? CircularProgressIndicator()
                          : CustomText("sign in"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
