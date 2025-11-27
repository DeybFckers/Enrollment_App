import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:image/image.dart' as img;

class FileHelper {

  static Future<PlatformFile?> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png'],
      withData: true,
    );

    return result?.files.first;
  }

  static Future<Uint8List?> resizeImage(PlatformFile file) async {
 
  Uint8List? bytes = file.bytes;

  if (bytes == null && file.path != null) {
    bytes = await File(file.path!).readAsBytes();
  }

  if (bytes == null) return null;

  final originalImage = img.decodeImage(bytes);
  if (originalImage == null) return null;

  final resizedImage = img.copyResize(
    originalImage,
    width: 200,
    height: 200,
    interpolation: img.Interpolation.cubic,
  );

  return Uint8List.fromList(img.encodePng(resizedImage));
  }
}