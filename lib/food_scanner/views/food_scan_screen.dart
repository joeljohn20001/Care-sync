import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:untitled/food_scanner/model/food_scan_output.dart';

import '../../widgets/AppElevatedButton.dart';
import '../bloc/food_scan_bloc.dart';
import '../bloc/food_scan_event.dart';
import '../bloc/food_scan_state.dart';
import '../widget/image_picker_widget.dart';
import '../widget/picked_image_widget.dart';

class FoodScanScreen extends StatelessWidget {
  const FoodScanScreen({super.key});
  Widget _buildSuitabilityIndicator(bool isSuitable) {
    return Row(
      children: [
        Icon(
          isSuitable ? Icons.check_circle : Icons.cancel,
          color: isSuitable ? Colors.green : Colors.red,
          size: 28.0,
        ),
        const SizedBox(width: 8.0),
        Text(
          isSuitable ? 'Yes' : 'No',
          style: TextStyle(
            fontSize: 16.0,
            color: isSuitable ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientGrid(List<String> ingredients) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Adjust the number of columns as needed
        childAspectRatio: 3,
        crossAxisSpacing: 6.0,
        mainAxisSpacing: 6.0,
      ),
      itemCount: ingredients.length,
      itemBuilder: (context, index) {
        final ingredient = ingredients[index];
        return Container(
          padding: const EdgeInsets.all(6.0),
          child: Text(
            ingredient,
            textAlign: TextAlign.start,
            style: const TextStyle(fontSize: 16.0),
          ),
        );
      },
    );
  }

  Widget _buildFoodImageIndicator(bool isFoodImage) {
    return Row(
      children: [
        Icon(
          isFoodImage ? Icons.check_circle : Icons.cancel,
          color: isFoodImage ? Colors.green : Colors.red,
          size: 32.0,
        ),
        const SizedBox(width: 8.0),
        Text(
          isFoodImage ? 'Yes' : 'No',
          style: TextStyle(
            fontSize: 18.0,
            color: isFoodImage ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FoodScanBloc>(
        create: (context) => FoodScanBloc(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Food Scanner',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold)),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: CustomScrollView(
              slivers: [
                BlocBuilder<FoodScanBloc, FoodScanState>(
                  builder: (context, state) {
                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 32.0,
                          children: [
                            ImagePickerWidget(
                              icon: "assets/images/capture.png",
                              onTap: () {
                                BlocProvider.of<FoodScanBloc>(context)
                                    .add(CaptureCameraImageEvent());
                              },
                              title: "Camera",
                            ),
                            const Text('OR'),
                            ImagePickerWidget(
                              icon: "assets/images/add_photo.png",
                              onTap: () {
                                BlocProvider.of<FoodScanBloc>(context)
                                    .add(ImagePickerEvent());
                              },
                              title: 'Gallery',
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                BlocSelector<FoodScanBloc, FoodScanState, String?>(
                  selector: (state) {
                    return state.selectedImagePath;
                  },
                  builder: (context, state) {
                    if (state == null || state.isEmpty) {
                      return const SliverToBoxAdapter(
                        child: SizedBox.shrink(),
                      );
                    }
                    return SliverToBoxAdapter(
                        child: Column(
                      children: [
                        PickedImageWidget(
                          onTap: () {},
                          path: state,
                        ),
                        const SizedBox(height: 10),
                        AppElevationButton(
                            onClick: () async {
                              context
                                  .read<FoodScanBloc>()
                                  .add(SubmitImageForScanEvent());
                            },
                            text: 'Check Food'),
                      ],
                    ));
                  },
                ),
                BlocSelector<FoodScanBloc, FoodScanState, bool?>(
                  selector: (state) {
                    return state.isFetchingFoodInput;
                  },
                  builder: (context, isFetchingFoodInput) {
                    if ((isFetchingFoodInput == null) ||
                        (isFetchingFoodInput == false)) {
                      return const SliverToBoxAdapter(
                        child: SizedBox.shrink(),
                      );
                    }
                    return SliverToBoxAdapter(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20.0),
                        Center(
                          child: LoadingAnimationWidget.staggeredDotsWave(
                            color: const Color(0xFF0854BA),
                            size: 50,
                          ),
                        ),
                      ],
                    ));
                  },
                ),
                BlocSelector<FoodScanBloc, FoodScanState, FoodScanOutput?>(
                  selector: (state) {
                    return state.scanOutput;
                  },
                  builder: (context, scanOutput) {
                    if (scanOutput == null) {
                      return const SliverToBoxAdapter(
                        child: SizedBox.shrink(),
                      );
                    }
                    return SliverToBoxAdapter(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20.0),
                        _buildSectionTitle('Is there food in this image?'),
                        const SizedBox(height: 10.0),
                        _buildFoodImageIndicator(scanOutput.isFoodImage),
                        const SizedBox(height: 20.0),
                        _buildSectionTitle('Can I eat this?'),
                        const SizedBox(height: 10.0),
                        _buildSuitabilityIndicator(scanOutput.isSuitable),
                        const SizedBox(height: 20.0),
                        _buildSectionTitle('Ingredients'),
                        _buildIngredientGrid(scanOutput.recipeName),
                        Text(
                          scanOutput.description,
                          style: const TextStyle(fontSize: 16.0),
                        ),
                      ],
                    ));
                  },
                ),
              ],
            ),
          ),
        ));
  }
}
