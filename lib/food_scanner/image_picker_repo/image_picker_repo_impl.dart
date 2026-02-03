import '../../utils/image_picker_utils.dart';
import 'image_picker_repo.dart';

class ImagePickerRepoImpl implements ImagePickerRepo {
  @override
  Future<String?> getImageFromPicker() {
    return ImagePickerUtils().pickGalleryImage();
  }

  @override
  Future<String?> captureCameraImage() {
    return ImagePickerUtils().captureCameraImage();
  }
}
