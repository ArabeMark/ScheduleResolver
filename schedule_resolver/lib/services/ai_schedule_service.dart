import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/schedule_analysis.dart';
import '../models/task_model.dart';

class AnalysisProvider extends ChangeNotifier {

  ScheduleAnalysis? _currentAnalysis;
  bool _isLoading = false;
  String? _errorMessaage;

  final String _apiKey = 'YOUR_API_KEY';

  Future<void> analyzeSchedule(List<TaskModel> tasks) async {
    if (_apiKey || tasks.isEmpty) return;
    _isLoading = true;
    _errorMessaage = null;
    notifyListeners();

    try {
      final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
      final tasksJson = jsonEncode(tasks.map((t) => t.toJson()).toList());
      final prompt ;
    } catch (e) {
      _errorMessaage = e.toString();
    }


  }




}