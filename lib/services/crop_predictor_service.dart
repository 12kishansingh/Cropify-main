import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class CropPredictorService {
  static bool _isInitialized = false;

  static const List<String> cropLabels = [
    "apple", "banana", "blackgram", "chickpea", "coconut",
    "coffee", "cotton", "grapes", "jute", "kidneybeans", "lentil",
    "maize", "mango", "mothbeans", "mungbean", "muskmelon",
    "orange", "papaya", "pigeonpeas", "pomegranate", "rice", "watermelon"
  ];

  static Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // For web platform, we'll use a simplified approach
      if (kIsWeb) {
        print('Running on web platform - using simplified prediction');
      } else {
        // For mobile platforms, we would load TensorFlow Lite
        print('Mobile platform detected - TensorFlow Lite would be loaded here');
      }
      _isInitialized = true;
    } catch (e) {
      print('Error initializing crop predictor: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> predict(List<double> inputs) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      // Simplified prediction logic for demonstration
      // In a real app, this would use the TensorFlow Lite model
      
      // Simple rule-based prediction based on input ranges
      String predictedCrop;
      double confidence;
      
      if (inputs[0] > 100 && inputs[1] > 100) { // High N and P
        predictedCrop = "rice";
        confidence = 85.5;
      } else if (inputs[3] > 30 && inputs[4] > 70) { // High temp and humidity
        predictedCrop = "banana";
        confidence = 78.2;
      } else if (inputs[5] > 6.5 && inputs[6] > 150) { // High pH and rainfall
        predictedCrop = "cotton";
        confidence = 72.8;
      } else if (inputs[2] > 150 && inputs[3] < 25) { // High K, low temp
        predictedCrop = "apple";
        confidence = 68.4;
      } else {
        // Default prediction
        predictedCrop = "maize";
        confidence = 65.0;
      }

      return {
        'crop': predictedCrop,
        'confidence': confidence,
        'probabilities': List.generate(22, (index) => 
          index == cropLabels.indexOf(predictedCrop) ? confidence / 100 : 0.01),
      };
    } catch (e) {
      print('Prediction error: $e');
      throw Exception('Prediction failed: $e');
    }
  }

  static void dispose() {
    _isInitialized = false;
  }
} 