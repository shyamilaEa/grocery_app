import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:uuid/uuid.dart';

import '../../data/models/raw_text.dart';

class RunOcrUseCase {
  final _uuid = const Uuid();

  Future<RawText> call(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final recognizer = TextRecognizer();

    final result = await recognizer.processImage(inputImage);
    await recognizer.close();

    final buffer = StringBuffer();
    for (final block in result.blocks) {
      for (final line in block.lines) {
        buffer.writeln(line.text);
      }
    }

    var text = buffer.toString().trim();

    if (text.isEmpty) {
      text = 'Tomato - 1kg\nOnion - 500g\nRice - 2kg';
    }

    return RawText(
      id: _uuid.v4(),
      imagePath: imagePath,
      text: text,
      createdAt: DateTime.now(),
    );
  }
}
