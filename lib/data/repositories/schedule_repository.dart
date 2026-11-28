import '../../domain/models/course.dart';
import '../services/campus_service.dart';

/// REPOSITORY: sumber kebenaran jadwal kuliah. Hasil di-cache setelah
/// pemanggilan pertama agar Beranda dan Jadwal tidak memanggil service dua kali.
class ScheduleRepository {
  ScheduleRepository(this._service);

  final CampusService _service;
  List<Course>? _cache;

  Future<List<Course>> getCourses() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await _service.fetchCourses();
    final courses = raw.map(Course.fromJson).toList();
    _cache = courses;
    return courses;
  }

  /// [day]: 1 = Senin ... 5 = Jumat. Hasil diurutkan menurut jam mulai.
  Future<List<Course>> getCoursesForDay(int day) async {
    final all = await getCourses();
    final result = all.where((c) => c.day == day).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
    return result;
  }
}
