import 'package:untitled/food_scanner/model/food_scan_output.dart';

class FoodScanState {
  final String? selectedImagePath;
  final FoodScanOutput? scanOutput;
  final bool? isFetchingFoodInput;

  FoodScanState(this.selectedImagePath, this.isFetchingFoodInput,
      {this.scanOutput});

  FoodScanState copyWith(
      {String? selectedImagePath,
      FoodScanOutput? foodScanOutput,
      bool? isFetchingFoodInput}) {
    return FoodScanState(
      selectedImagePath ?? this.selectedImagePath,
      isFetchingFoodInput ?? this.isFetchingFoodInput,
      scanOutput: foodScanOutput ?? this.scanOutput,
    );
  }
}
