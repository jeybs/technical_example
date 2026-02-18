import 'package:flutter/material.dart';

/// Reusable loading dialog
class LoadingDialog {
  factory LoadingDialog() => _instance;

  LoadingDialog._internal();

  static final LoadingDialog _instance = LoadingDialog._internal();

  static Future<void> show(BuildContext context) async {
    await showDialog(
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(.5),
      context: context,
      builder: (_) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 120,
                width: 140,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Center(
                  child: CircularProgressIndicator(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void hide(BuildContext context) {
    Navigator.pop(context);
  }
}
