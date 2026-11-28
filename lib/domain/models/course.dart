/// Mata kuliah dalam jadwal mingguan. [day]: 1 = Senin ... 5 = Jumat.
class Course {
  final int id;
  final String code;
  final String name;
  final String lecturer;
  final String room;
  final int day;
  final String startTime;
  final String endTime;

  const Course({
    required this.id,
    required this.code,
    required this.name,
    required this.lecturer,
    required this.room,
    required this.day,
    required this.startTime,
    required this.endTime,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as int,
      code: json['code'] as String,
      name: json['name'] as String,
      lecturer: json['lecturer'] as String,
      room: json['room'] as String,
      day: json['day'] as int,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
    );
  }
}
