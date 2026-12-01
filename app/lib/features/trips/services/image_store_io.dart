import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'image_store.dart';

ImageStore createImageStore() => _FileImageStore();

class _FileImageStore implements ImageStore {
  @override
  Future<String> save(List<int> bytes, String fileName, {String folder = 'flight_images'}) async {
    final appDir = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(appDir.path, folder));
    if (!await dir.exists()) await dir.create(recursive: true);
    await File(p.join(dir.path, fileName)).writeAsBytes(bytes);
    return p.join(folder, fileName);
  }

  @override
  Future<Uint8List?> load(String relPath) async {
    final appDir = await getApplicationDocumentsDirectory();
    final file = File(p.join(appDir.path, relPath));
    return await file.exists() ? file.readAsBytes() : null;
  }
}
