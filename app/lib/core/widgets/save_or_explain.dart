import 'package:flutter/material.dart';

import '../api_error.dart';

/// Runs [action]; on failure tells the user and returns false, so a form stays open with its input.
Future<bool> saveOrExplain(
  BuildContext context,
  Future<void> Function() action, {
  String fallback = 'Could not save. Please try again.',
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final errorColor = Theme.of(context).colorScheme.error;
  try {
    await action();
    return true;
  } catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text(apiErrorMessage(e, fallback: fallback)), backgroundColor: errorColor),
    );
    return false;
  }
}
