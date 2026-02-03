class FoodScanOutput {
  final List<String> recipeName;
  final bool isFoodImage;
  final bool isSuitable;
  final String description;

  FoodScanOutput({
    required this.recipeName,
    required this.isFoodImage,
    required this.isSuitable,
    required this.description,
  });

  factory FoodScanOutput.fromJson(Map<String, dynamic> json) {
    return FoodScanOutput(
      recipeName: (json['food_scan_output']['recipeName'] as List<dynamic>)
          .map((e) => e['ingredient'] as String)
          .toList(),
      isFoodImage: json['food_scan_output']['is_food_image'] as bool,
      isSuitable: json['food_scan_output']['is_suitable'] as bool,
      description: json['food_scan_output']['description'] as String,
    );
  }
}
