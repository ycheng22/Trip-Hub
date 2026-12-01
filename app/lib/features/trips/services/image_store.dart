import 'dart:typed_data';

import 'image_store_io.dart' if (dart.library.js_interop) 'image_store_web.dart' as impl;

/// Keeps card photos on this device: files on phones, memory for the session on web.
abstract class ImageStore {
  /// Saves [bytes] and returns the relative path to keep in the local database.
  Future<String> save(List<int> bytes, String fileName, {String folder = 'flight_images'});

  /// The image bytes, or null when the image is no longer on this device.
  Future<Uint8List?> load(String relPath);
}

ImageStore createImageStore() => impl.createImageStore();
