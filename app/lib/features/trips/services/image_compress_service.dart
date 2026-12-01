import 'dart:typed_data';

import 'package:image/image.dart' as img;

class ImageCompressService {
  static const int maxLongEdge = 1600;
  static const int jpegQuality = 80;
  static const int maxFileSizeBytes = 3 * 1024 * 1024; // 3MB

  /// Compresses the image and returns the bytes.
  /// Throws an exception if the resulting size is still > 3MB.
  Future<Uint8List> compressImage(Uint8List bytes) async {
    img.Image? decodedImage = img.decodeImage(bytes);
    if (decodedImage == null) {
      throw Exception('Failed to decode image');
    }

    img.Image resizedImage = decodedImage;
    if (decodedImage.width > maxLongEdge || decodedImage.height > maxLongEdge) {
      if (decodedImage.width > decodedImage.height) {
        resizedImage = img.copyResize(decodedImage, width: maxLongEdge);
      } else {
        resizedImage = img.copyResize(decodedImage, height: maxLongEdge);
      }
    }

    final compressedBytes = img.encodeJpg(resizedImage, quality: jpegQuality);
    
    if (compressedBytes.length > maxFileSizeBytes) {
      throw Exception('Image is too large even after compression.');
    }

    return compressedBytes;
  }
}
