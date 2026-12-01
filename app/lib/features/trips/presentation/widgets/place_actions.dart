import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_spacing.dart';

/// Navigate / Uber / Lyft / Call buttons for a place. Renders nothing without an address or phone.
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

    Widget action(IconData icon, String label, VoidCallback onTap) => Padding(
          padding: const EdgeInsets.only(right: AppSpacing.xs),
          child: OutlinedButton.icon(
            onPressed: onTap,
            icon: Icon(icon, size: 16),
            label: Text(label),
            style: OutlinedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              textStyle: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        );

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            if (_hasAddress) ...[
              action(Icons.directions, 'Navigate', () => _open(context, [
                    'https://www.google.com/maps/search/?api=1&query=$enc',
                  ], address!)),
              action(Icons.local_taxi, 'Uber', () => _open(context, [
                    if (!kIsWeb) 'uber://?action=setPickup&pickup=my_location&dropoff[formatted_address]=$enc',
                    'https://m.uber.com/ul/?action=setPickup&pickup=my_location&dropoff[formatted_address]=$enc',
                  ], address!)),
              action(Icons.local_taxi_outlined, 'Lyft', () => _open(context, [
                    if (!kIsWeb) 'lyft://ridetype?id=lyft',
                    'https://ride.lyft.com/',
                  ], address!)),
            ],
            if (_hasPhone)
              action(Icons.call, 'Call', () => _open(context, ['tel:${phone!.trim()}'], phone!)),
          ],
        ),
      ),
    );
  }
}
