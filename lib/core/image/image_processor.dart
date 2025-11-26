import 'dart:io';
import 'package:image/image.dart' as img;

class ImagePreprocessor {
  static File process(File file) {
    final bytes = file.readAsBytesSync();
    img.Image? image = img.decodeImage(bytes);

    if (image == null) return file;

    // Convert to grayscale
    image = img.grayscale(image);

    // Increase contrast
    image = img.adjustColor(image, contrast: 1.2);

    final processedBytes = img.encodeJpg(image);
    file.writeAsBytesSync(processedBytes);

    return file;
  }
}
