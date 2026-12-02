import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';

/// Navigate (main), Uber, Lyft and Call (icon) buttons for a place. Renders nothing without an address or phone.
class PlaceActions extends StatelessWidget {
  final String? address;
  final String? phone;

  const PlaceActions({super.key, required this.address, this.phone});

  bool get _hasAddress => address != null && address!.trim().isNotEmpty;
  bool get _hasPhone => phone != null && phone!.trim().isNotEmpty;

  /// Tries each URL in order; if none opens, copies [fallbackText] and tells the user.
  static Future<void> _open(BuildContext context, List<String> urls, String fallbackText) async {
    for (final url in urls) {
      try {
        if (await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) return;
      } catch (_) {
        // Try the next URL.
      }
    }
    await Clipboard.setData(ClipboardData(text: fallbackText));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied to clipboard')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasAddress && !_hasPhone) return const SizedBox.shrink();
    final enc = _hasAddress ? Uri.encodeQueryComponent(address!.trim()) : '';

    final label = Theme.of(context).textTheme.labelMedium;
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.row));
    const size = Size(44, 44);
    const padding = EdgeInsets.symmetric(horizontal: 7);
    const density = VisualDensity.standard;

    Widget outlined(Widget child, VoidCallback onTap, {EdgeInsets pad = padding}) => OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            minimumSize: size,
            padding: pad,
            shape: shape,
            visualDensity: density,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            textStyle: label,
          ),
          child: child,
        );

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        spacing: 5,
        runSpacing: 6,
        children: [
          if (_hasAddress) ...[
            FilledButton.icon(
              onPressed: () => _open(context, [
                'https://www.google.com/maps/search/?api=1&query=$enc',
              ], address!),
              icon: const Icon(AppIcons.navigation, size: 16),
              label: const Text('Navigate'),
              style: FilledButton.styleFrom(
                minimumSize: size,
                padding: padding,
                shape: shape,
                visualDensity: density,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                textStyle: label,
              ),
            ),
            outlined(const Text('Uber'), () => _open(context, [
                  if (!kIsWeb) 'uber://?action=setPickup&pickup=my_location&dropoff[formatted_address]=$enc',
                  'https://m.uber.com/ul/?action=setPickup&pickup=my_location&dropoff[formatted_address]=$enc',
                ], address!)),
            outlined(const Text('Lyft'), () => _open(context, [
                  if (!kIsWeb) 'lyft://ridetype?id=lyft',
                  'https://ride.lyft.com/',
                ], address!)),
          ],
          if (_hasPhone)
            Tooltip(
              message: 'Call',
              child: outlined(
                const Icon(AppIcons.phone, size: 17, semanticLabel: 'Call'),
                () => _open(context, ['tel:${phone!.trim()}'], phone!),
                pad: EdgeInsets.zero,
              ),
            ),
        ],
      ),
    );
  }
}
