import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';

/// VIEWMODEL Jadwal: menyimpan hari yang dipilih (Senin-Jumat).
class ScheduleViewModel extends ChangeNotifier {
  ScheduleViewModel(this._repository) {
    final weekday = DateTime.now().weekday;
    _selectedDay = weekday <= 5 ? weekday : 1;
  }

  final ScheduleRepository _repository;

  bool _isLoading = true;
  String? _error;
  List<Course> _courses = [];
  late int _selectedDay;

  bool get isLoading => _isLoading;
  String? get error => _error;
  int get selectedDay => _selectedDay;

  List<Course> get coursesForSelectedDay =>
      _courses.where((c) => c.day == _selectedDay).toList()
        ..sort((a, b) => a.startTime.compareTo(b.startTime));

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _courses = await _repository.getCourses();
    } catch (_) {
      _error = 'Gagal memuat jadwal. Periksa koneksi internet lalu coba lagi.';
    }

    _isLoading = false;
    notifyListeners();
  }

  void selectDay(int day) {
    _selectedDay = day;
    notifyListeners();
  }
}
