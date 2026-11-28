import 'package:flutter/foundation.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

/// VIEWMODEL Beranda: menggabungkan data dari [ScheduleRepository]
/// dan [TaskRepository].
class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required ScheduleRepository scheduleRepository,
    required TaskRepository taskRepository,
  })  : _scheduleRepository = scheduleRepository,
        _taskRepository = taskRepository {
    // Saat tugas dicentang di tab Tugas, Beranda ikut diperbarui.
    _taskRepository.addListener(notifyListeners);
  }

  final ScheduleRepository _scheduleRepository;
  final TaskRepository _taskRepository;

  bool _isLoading = true;
  String? _error;
  List<Course> _todayCourses = [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Course> get todayCourses => _todayCourses;
  List<Task> get pendingTasks => _taskRepository.pendingTasks;

  /// Akhir pekan tidak ada kuliah, jadi ditampilkan jadwal hari Senin.
  bool get isWeekend => DateTime.now().weekday > 5;
  int get displayDay => isWeekend ? 1 : DateTime.now().weekday;
  String get coursesTitle => isWeekend ? 'Kuliah Senin' : 'Kuliah Hari Ini';

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      late List<Course> courses;
      await Future.wait<void>([
        _scheduleRepository.getCoursesForDay(displayDay).then((v) => courses = v),
        _taskRepository.load(),
      ]);
      _todayCourses = courses;
    } catch (_) {
      _error = 'Gagal memuat data. Periksa koneksi internet lalu coba lagi.';
    }

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _taskRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
