import 'package:flutter/material.dart';

abstract class AppState {
  static void loadingDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            spacing: 10,
            children: [CircularProgressIndicator(), Text('loading...')],
          ),
        ),
      ),
    );
  }

  static void errorDialog(BuildContext context, {required String error}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => PopScope(
        canPop: true,
        child: AlertDialog(
          title: Text('Error'),
          content: Text(error),
          actions: [
            MaterialButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Ok'),
            ),
          ],
        ),
      ),
    );
  }
}
