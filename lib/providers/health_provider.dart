import 'package:flutter/material.dart';

enum MoodType { energized, calm, focused, tired, stressed }

class HealthProvider extends ChangeNotifier {
  // Water Tracker
  int _waterGlassesDrank = 6; // 6 glasses * 250ml = 1500ml
  final int _targetWaterGlasses = 10; // 2500ml target

  // Activity Metrics
  int _stepsCount = 8420;
  final int _targetSteps = 10000;
  final int _activeMinutes = 45;
  final int _targetActiveMinutes = 60;
  int _caloriesBurned = 480;
  final int _targetCalories = 600;

  // Sleep & Recovery
  final double _sleepHours = 7.5;
  final int _sleepQualityScore = 88; // 88%

  // Mood Tracker
  MoodType _currentMood = MoodType.energized;

  // Getters
  int get waterGlassesDrank => _waterGlassesDrank;
  int get targetWaterGlasses => _targetWaterGlasses;
  int get waterMlDrank => _waterGlassesDrank * 250;
  int get targetWaterMl => _targetWaterGlasses * 250;
  double get waterProgress => (_waterGlassesDrank / _targetWaterGlasses).clamp(0.0, 1.0);

  int get stepsCount => _stepsCount;
  int get targetSteps => _targetSteps;
  double get stepsProgress => (_stepsCount / _targetSteps).clamp(0.0, 1.0);

  int get activeMinutes => _activeMinutes;
  int get targetActiveMinutes => _targetActiveMinutes;

  int get caloriesBurned => _caloriesBurned;
  int get targetCalories => _targetCalories;

  double get sleepHours => _sleepHours;
  int get sleepQualityScore => _sleepQualityScore;

  MoodType get currentMood => _currentMood;

  // Actions
  void addWaterGlass() {
    if (_waterGlassesDrank < _targetWaterGlasses + 4) {
      _waterGlassesDrank++;
      notifyListeners();
    }
  }

  void removeWaterGlass() {
    if (_waterGlassesDrank > 0) {
      _waterGlassesDrank--;
      notifyListeners();
    }
  }

  void setMood(MoodType mood) {
    _currentMood = mood;
    notifyListeners();
  }

  void logSteps(int additionalSteps) {
    _stepsCount += additionalSteps;
    _caloriesBurned += (additionalSteps * 0.04).toInt();
    notifyListeners();
  }
}
