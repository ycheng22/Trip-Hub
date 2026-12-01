import 'dart:typed_data';

import 'image_store.dart';

ImageStore createImageStore() => _MemoryImageStore();

/// Images last until the page is reloaded.
class _MemoryImageStore implements ImageStore {
  static final _images = <String, Uint8List>{};

  @override
  Future<String> save(List<int> bytes, String fileName, {String folder = 'flight_images'}) async {
    final relPath = '$folder/$fileName';
    _images[relPath] = Uint8List.fromList(bytes);
    return relPath;
  }

  @override
  Future<Uint8List?> load(String relPath) async => _images[relPath];
}
