import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PredictionData {
  final bool success;
  final String message;
  final String predictedCondition;
  final String predictionSummary;
  final String estimatedReadyDate;
  final int estimatedDaysRemaining;
  final String recommendation;
  final String trendSummary;
  final double confidenceScore;

  PredictionData({
    this.success = false,
    this.message = '',
    this.predictedCondition = 'N/A',
    this.predictionSummary = 'No prediction generated yet.',
    this.estimatedReadyDate = 'N/A',
    this.estimatedDaysRemaining = 0,
    this.recommendation = 'Please generate a prediction to see recommendations.',
    this.trendSummary = 'N/A',
    this.confidenceScore = 0.0,
  });

  factory PredictionData.fromJson(Map<String, dynamic> json) {
    return PredictionData(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      predictedCondition: json['predictedCondition'] ?? 'NEEDS_ATTENTION',
      predictionSummary: json['predictionSummary'] ?? 'N/A',
      estimatedReadyDate: json['estimatedReadyDate'] ?? 'N/A',
      estimatedDaysRemaining: json['estimatedDaysRemaining'] ?? 0,
      recommendation: json['recommendation'] ?? 'N/A',
      trendSummary: json['trendSummary'] ?? 'N/A',
      confidenceScore: (json['confidenceScore'] ?? 0.0).toDouble(),
    );
  }
}

class PredictionProvider extends ChangeNotifier {
  final ApiService _apiService;
  PredictionData _currentPrediction = PredictionData();
  bool _isLoading = false;

  PredictionProvider(this._apiService);

  PredictionData get currentPrediction => _currentPrediction;
  bool get isLoading => _isLoading;

  Future<void> generatePrediction({int? batchId}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final json = await _apiService.generatePrediction(batchId: batchId);
      _currentPrediction = PredictionData.fromJson(json);
    } catch (e) {
      debugPrint('Error generating prediction: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
