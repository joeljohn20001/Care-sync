import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:untitled/food_scanner/model/food_scan_output.dart';

class GeminiService {
  final String apiKey;

  GeminiService({required this.apiKey});

  Future<FoodScanOutput?> sendPromptWithJson(
      Uint8List bitmapBytes, List<String> healthConditions) async {
    try {
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: apiKey,
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
          responseSchema: Schema(
            SchemaType.object,
            description: 'food scan output',
            properties: {
              'food_scan_output': Schema(
                SchemaType.object,
                description: 'food scan output',
                properties: {
                  'recipeName': Schema(
                    SchemaType.array,
                    description: 'List of recipes',
                    items: Schema(
                      SchemaType.object,
                      description: 'A recipe',
                      properties: {
                        'ingredient': Schema(
                          SchemaType.string,
                          description: 'Name of the Ingredient',
                          nullable: false,
                        ),
                      },
                      requiredProperties: ['ingredient'],
                    ),
                  ),
                  'is_food_image': Schema(
                    SchemaType.boolean,
                    description: 'Whether image is of food type',
                    nullable: false,
                  ),
                  'is_suitable': Schema(
                    SchemaType.boolean,
                    description:
                        'Whether food is suitable for person with disease conditions',
                    nullable: false,
                  ),
                  'description': Schema(
                    SchemaType.string,
                    description:
                        'Description of why food is suitable or not suitable for person with disease conditions',
                    nullable: false,
                  ),
                },
                requiredProperties: [
                  'recipeName',
                  'is_food_image',
                  'is_suitable',
                  'description'
                ],
              ),
            },
            requiredProperties: ['food_scan_output'],
          ),
        ),
      );
      String healthConditionsString = healthConditions.join(", ");
      final content = [
        Content.multi([
          TextPart(
              "List out ingredient in which food made. Whether image is of food type. Check whether food is suitable for person with $healthConditionsString. Give description of why food is suitable or not suitable for person with disease conditions. Give output in json format"),
          DataPart('image/jpeg', bitmapBytes),
        ])
      ];
      final response = await model.generateContent(content);
      if (response.text != null) {
        return FoodScanOutput.fromJson(jsonDecode(response.text!));
      } else {
        debugPrint('No text in response');
        return null;
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
    return null;
  }

  Future<Uint8List> convertImageToUint8List(Image image) async {
    final completer = Completer<Uint8List>();
    image.image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener(
        (ImageInfo info, bool synchronousCall) async {
          final byteData =
              await info.image.toByteData(format: ImageByteFormat.png);
          final bytes = byteData!.buffer.asUint8List();
          completer.complete(bytes);
        },
      ),
    );
    return completer.future;
  }
}
