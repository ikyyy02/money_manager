import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'dart:typed_data';

class ImageService {
  static Future<String> saveImage(File imageFile, String transactionId) async {
    try {
      // Get app documents directory
      final directory = await getApplicationDocumentsDirectory();
      final imageDir = Directory('${directory.path}/transaction_images');
      
      // Create directory if it doesn't exist
      if (!await imageDir.exists()) {
        await imageDir.create(recursive: true);
      }

      // Read and compress image
      final originalBytes = await imageFile.readAsBytes();
      final originalImage = img.decodeImage(originalBytes);
      
      if (originalImage == null) {
        throw Exception('Failed to decode image');
      }

      // Resize image to max 800px width while maintaining aspect ratio
      final resizedImage = img.copyResize(
        originalImage,
        width: 800,
        maintainAspect: true,
      );

      // Compress and save as JPEG with 85% quality
      final compressedBytes = Uint8List.fromList(
        img.encodeJpg(resizedImage, quality: 85),
      );

      // Save image
      final savedFile = File('${imageDir.path}/$transactionId.jpg');
      await savedFile.writeAsBytes(compressedBytes);

      return savedFile.path;
    } catch (e) {
      throw Exception('Failed to save image: $e');
    }
  }

  static Future<bool> deleteImage(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) return true;
    
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<File?> getImageFile(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) return null;
    
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        return file;
      }
    } catch (e) {
      // File doesn't exist or error reading
    }
    return null;
  }
}



