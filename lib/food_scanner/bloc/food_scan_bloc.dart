import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/database/DataManager.dart';
import 'package:untitled/food_scanner/bloc/food_scan_event.dart';
import 'package:untitled/food_scanner/bloc/food_scan_state.dart';
import 'package:untitled/food_scanner/model/food_scan_output.dart';

import '../../foodScan/health_condition.dart';
import '../../utils/GeminiService.dart';
import '../image_picker_repo/image_picker_repo_impl.dart';

class FoodScanBloc extends Bloc<FoodScanEvent, FoodScanState> {
  FoodScanBloc() : super(FoodScanState(null, null)) {
    on<ImagePickerEvent>((event, emit) async {
      String? path = await ImagePickerRepoImpl().getImageFromPicker();
      if (path != null) {
        emit(state.copyWith(selectedImagePath: path));
      }
    });
    on<CaptureCameraImageEvent>((event, emit) async {
      String? path = await ImagePickerRepoImpl().captureCameraImage();
      if (path != null) {
        emit(state.copyWith(selectedImagePath: path));
      }
    });
    on<DeletePickerEvent>((event, emit) async {
      emit(state.copyWith());
    });
    on<SubmitImageForScanEvent>((event, emit) async {
      emit(state.copyWith(isFetchingFoodInput: true));
      final data = await DataManager().getHealthConditions();
      List<String> healthConditionNames =
          data.map((map) => HealthCondition.fromMap(map).name).toList();
      GeminiService geminiService =
          GeminiService(apiKey: "AIzaSyBeuP7bn8SoTGxsJykMWm-qZiC0hxq5UkY");
      Uint8List imageBytes = (await geminiService
          .convertImageToUint8List(Image.file(File(state.selectedImagePath!))));
      FoodScanOutput? foodScanOutput = await geminiService.sendPromptWithJson(
          imageBytes, healthConditionNames);
      if (foodScanOutput != null) {
        emit(state.copyWith(foodScanOutput: foodScanOutput));
      }
      emit(state.copyWith(isFetchingFoodInput: false));
    });
  }
}
