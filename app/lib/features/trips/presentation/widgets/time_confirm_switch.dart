import 'package:flutter/material.dart';

/// "These times are correct" — reminders only fire for confirmed times.
class TimeConfirmSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const TimeConfirmSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('These times are correct'),
      subtitle: const Text('Reminders only fire for times you confirm.'),
      value: value,
      onChanged: onChanged,
    );
  }
}
