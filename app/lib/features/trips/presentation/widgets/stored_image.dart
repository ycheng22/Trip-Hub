import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../services/image_store.dart';

/// A device-local card image. [missing] is shown when the image is gone.
class StoredImage extends StatefulWidget {
  final String relPath;
  final BoxFit fit;
  final int? cacheWidth;
  final Widget missing;

  const StoredImage(
    this.relPath, {
    super.key,
    this.fit = BoxFit.contain,
    this.cacheWidth,
    this.missing = const Center(child: Text('Image no longer on this device')),
  });

  @override
  State<StoredImage> createState() => _StoredImageState();
}

class _StoredImageState extends State<StoredImage> {
  late Future<Uint8List?> _bytes = createImageStore().load(widget.relPath);

  @override
  void didUpdateWidget(StoredImage old) {
    super.didUpdateWidget(old);
    if (old.relPath != widget.relPath) _bytes = createImageStore().load(widget.relPath);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _bytes,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) return const SizedBox.shrink();
        final bytes = snap.data;
        if (bytes == null) return widget.missing;
        return Image.memory(
          bytes,
          fit: widget.fit,
          cacheWidth: widget.cacheWidth,
          gaplessPlayback: true,
          errorBuilder: (_, _, _) => widget.missing,
        );
      },
    );
  }
}
