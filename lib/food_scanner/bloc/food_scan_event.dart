abstract class FoodScanEvent {}

class ImagePickerEvent extends FoodScanEvent {
  ImagePickerEvent();
}

class CaptureCameraImageEvent extends FoodScanEvent {
  CaptureCameraImageEvent();
}

class DeletePickerEvent extends FoodScanEvent {
  final String path;

  DeletePickerEvent(this.path);
}

class RemoveImageEvent extends FoodScanEvent {
  final String path;

  RemoveImageEvent(this.path);
}

class SubmitImageForScanEvent extends FoodScanEvent {
  SubmitImageForScanEvent();
}
