import 'dart:developer';

String? emailValidator(String? email) {
  if (email!.isEmpty) return "E-mail cannot be empty";
  if (!email.contains("@")) return "Invalid e-mail";
  if (!email.contains(".")) return "Invalid e-mail";
  return null;
}

String? passwordValidator(String? password) {
  if (password!.isEmpty) return "Password cannot be empty";
  if (password.contains(" ")) return "Invalid password";
  if (password.length < 6) return "Invalid Password";
  return null;
}

String? generalValidator(phone) {
  if (phone!.isEmpty) return "cannot be empty";
  return null;
}

String? confirmPasswordValidator(String password, String confirmPassword) {
  return null;
}
