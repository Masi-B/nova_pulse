import 'dart:async';
import 'package:flutter/material.dart';

enum PomodoroMode { focus, shortBreak, longBreak }

class PomodoroProvider extends ChangeNotifier {
  static const int focusDuration = 25 * 60; // 25 minutes
  static const int shortBreakDuration = 5 * 60; // 5 minutes
  static const int longBreakDuration = 15 * 60; // 15 minutes

  PomodoroMode _mode = PomodoroMode.focus;
  int _secondsRemaining = focusDuration;
  bool _isRunning = false;
  Timer? _timer;
  int _completedSessions = 4;
  int _totalFocusMinutesToday = 100;

  PomodoroMode get mode => _mode;
  int get secondsRemaining => _secondsRemaining;
  bool get isRunning => _isRunning;
  int get completedSessions => _completedSessions;
  int get totalFocusMinutesToday => _totalFocusMinutesToday;

  double get progressPercentage {
    final totalSecs = _getTotalDurationForMode(_mode);
    return 1.0 - (_secondsRemaining / totalSecs);
  }

  String get formattedTime {
    final mins = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final secs = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  int _getTotalDurationForMode(PomodoroMode m) {
    switch (m) {
      case PomodoroMode.focus:
        return focusDuration;
      case PomodoroMode.shortBreak:
        return shortBreakDuration;
      case PomodoroMode.longBreak:
        return longBreakDuration;
    }
  }

  void switchMode(PomodoroMode newMode) {
    _timer?.cancel();
    _isRunning = false;
    _mode = newMode;
    _secondsRemaining = _getTotalDurationForMode(newMode);
    notifyListeners();
  }

  void startTimer() {
    if (_isRunning) return;
    _isRunning = true;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _onSessionComplete();
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  void resetTimer() {
    _timer?.cancel();
    _isRunning = false;
    _secondsRemaining = _getTotalDurationForMode(_mode);
    notifyListeners();
  }

  void _onSessionComplete() {
    _timer?.cancel();
    _isRunning = false;

    if (_mode == PomodoroMode.focus) {
      _completedSessions++;
      _totalFocusMinutesToday += 25;
      if (_completedSessions % 4 == 0) {
        _mode = PomodoroMode.longBreak;
        _secondsRemaining = longBreakDuration;
      } else {
        _mode = PomodoroMode.shortBreak;
        _secondsRemaining = shortBreakDuration;
      }
    } else {
      _mode = PomodoroMode.focus;
      _secondsRemaining = focusDuration;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
