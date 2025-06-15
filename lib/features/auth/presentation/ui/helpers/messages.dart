import 'package:flutter/material.dart';

class MessagesService {
  static GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static showCustomSnackBar(String message, {bool error = false}) {
    final snackBar = SnackBar(
      backgroundColor: error ? Colors.red[400] : null,
      content: Text(
        message,
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );

    messengerKey.currentState!.showSnackBar(snackBar);
  }
}
