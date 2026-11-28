import 'package:flutter/foundation.dart';

import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';

/// VIEWMODEL Tugas: memisahkan tugas belum selesai dan selesai.
class TasksViewModel extends ChangeNotifier {
  TasksViewModel(this._repository) {
    _repository.addListener(notifyListeners);
  }

  final TaskRepository _repository;

  bool _isLoading = true;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Task> get pendingTasks => _repository.pendingTasks;
  List<Task> get doneTasks => _repository.doneTasks;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.load();
    } catch (_) {
      _error = 'Gagal memuat tugas. Periksa koneksi internet lalu coba lagi.';
    }

    _isLoading = false;
    notifyListeners();
  }

  void toggleTask(Task task) => _repository.toggle(task.id);

  @override
  void dispose() {
    _repository.removeListener(notifyListeners);
    super.dispose();
  }
}
