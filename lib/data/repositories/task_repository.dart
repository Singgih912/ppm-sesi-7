import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

/// REPOSITORY: sumber kebenaran daftar tugas.
/// Berupa [ChangeNotifier] agar Beranda dan badge tab Tugas ikut berubah
/// ketika tugas dicentang.
class TaskRepository extends ChangeNotifier {
  TaskRepository(this._service);

  final CampusService _service;

  List<Task> _tasks = [];
  bool _loaded = false;
  Future<void>? _inFlight;

  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> get pendingTasks =>
      _tasks.where((t) => !t.isDone).toList()
        ..sort((a, b) => a.dueDate.compareTo(b.dueDate));

  List<Task> get doneTasks =>
      _tasks.where((t) => t.isDone).toList()
        ..sort((a, b) => b.dueDate.compareTo(a.dueDate));

  int get pendingCount => _tasks.where((t) => !t.isDone).length;

  /// Memuat tugas dari service. Pemanggilan berikutnya memakai data yang
  /// sudah ada (kecuali [force]) agar status centang tidak hilang.
  Future<void> load({bool force = false}) {
    if (_loaded && !force) return Future.value();
    return _inFlight ??= _fetch().whenComplete(() => _inFlight = null);
  }

  Future<void> _fetch() async {
    final raw = await _service.fetchTasks();
    _tasks = raw.map(Task.fromJson).toList();
    _loaded = true;
    notifyListeners();
  }

  void toggle(int id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(isDone: !_tasks[index].isDone);
    notifyListeners();
  }
}
