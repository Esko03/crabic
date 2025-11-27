import 'package:flutter/foundation.dart';

class ProgressService extends ChangeNotifier {
  int _studyStreak = 7;
  int _overallProgress = 52;
  double _targetBand = 7.5;
  int _weeklyHours = 12;
  
  int get studyStreak => _studyStreak;
  int get overallProgress => _overallProgress;
  double get targetBand => _targetBand;
  int get weeklyHours => _weeklyHours;
  
  void updateProgress(int progress) {
    _overallProgress = progress;
    notifyListeners();
  }
  
  void incrementStreak() {
    _studyStreak++;
    notifyListeners();
  }
  
  void addStudyHours(int hours) {
    _weeklyHours += hours;
    notifyListeners();
  }
}
