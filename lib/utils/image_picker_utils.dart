import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerUtils {
  ImagePicker picker = ImagePicker();

  Future<String?> pickGalleryImage() async {
    try {
      final pickedFiles = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFiles != null) {
        return pickedFiles.path;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error picking image: $e');
      }
    }
    return null;
  }

  Future<String?> captureCameraImage() async {
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        return pickedFile.path;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error picking image: $e');
      }
    }
    return null;
  }
}
