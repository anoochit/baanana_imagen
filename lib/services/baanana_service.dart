import 'dart:typed_data';

import 'package:firebase_ai/firebase_ai.dart';

class BaananaService {
  final model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-2.5-flash-image-preview',
    // Configure the model to respond with text and images (required)
    generationConfig: GenerationConfig(
      responseModalities: [ResponseModalities.text, ResponseModalities.image],
    ),
  );

  Future<Uint8List> generateImage({required String prompt}) async {
    final inputPrompt = [Content.text(prompt)];
    try {
      final response = await model.generateContent(inputPrompt);
      if (response.inlineDataParts.isNotEmpty) {
        final imageBytes = response.inlineDataParts.first.bytes;
        return imageBytes;
      } else {
        // Handle the case where no images were generated
        throw ('no images were generated');
      }
    } on FirebaseAIException catch (e) {
      throw (e.message);
    }
  }
}
