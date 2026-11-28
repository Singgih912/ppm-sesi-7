/// SERVICE: simulasi server. Mengembalikan data JSON contoh
/// setelah jeda singkat menggunakan [Future.delayed].
class CampusService {
  CampusService({this.delay = const Duration(milliseconds: 900)});

  final Duration delay;

  Future<List<Map<String, dynamic>>> fetchCourses() async {
    await Future.delayed(delay);
    return [
      _course(1, 'IF301', 'Pemrograman Mobile', 'Dr. Rina Sari, M.Kom', 'Lab Komputer 3', 1, '08:00', '10:30'),
      _course(2, 'IF302', 'Basis Data Lanjut', 'Budi Santoso, M.T.', 'Ruang B2.04', 1, '13:00', '15:30'),
      _course(3, 'IF303', 'Rekayasa Perangkat Lunak', 'Dewi Lestari, M.Kom', 'Ruang A1.02', 2, '09:00', '11:30'),
      _course(4, 'IF304', 'Jaringan Komputer', 'Agus Pratama, M.T.', 'Lab Jaringan', 2, '13:00', '15:00'),
      _course(5, 'IF305', 'Kecerdasan Buatan', 'Dr. Hendra Wijaya', 'Ruang A2.01', 3, '08:00', '10:00'),
      _course(6, 'IF306', 'Interaksi Manusia & Komputer', 'Sari Melati, M.Kom', 'Ruang B1.03', 3, '10:30', '12:00'),
      _course(7, 'IF307', 'Praktikum Pemrograman Mobile', 'Dr. Rina Sari, M.Kom', 'Lab Komputer 3', 4, '09:00', '11:00'),
      _course(8, 'IF308', 'Statistika Terapan', 'Nur Hidayat, M.Si.', 'Ruang C1.01', 4, '13:00', '15:00'),
      _course(9, 'IF309', 'Etika Profesi', 'Prof. Laila Rahma', 'Ruang A1.05', 5, '08:00', '09:30'),
      _course(10, 'IF310', 'Proyek Perangkat Lunak', 'Dewi Lestari, M.Kom', 'Lab Komputer 1', 5, '10:00', '12:00'),
    ];
  }

  Future<List<Map<String, dynamic>>> fetchTasks() async {
    await Future.delayed(delay);
    final now = DateTime.now();
    String due(int days) => DateTime(now.year, now.month, now.day + days, 23, 59).toIso8601String();
    return [
      _task(1, 'Membuat UI Aplikasi Activity Counter', 'Pemrograman Mobile', due(1), false),
      _task(2, 'Laporan Normalisasi Basis Data', 'Basis Data Lanjut', due(2), false),
      _task(3, 'Dokumen SRS Sistem Perpustakaan', 'Rekayasa Perangkat Lunak', due(4), false),
      _task(4, 'Konfigurasi Router dan VLAN', 'Jaringan Komputer', due(5), false),
      _task(5, 'Ringkasan Jurnal Machine Learning', 'Kecerdasan Buatan', due(7), false),
      _task(6, 'Wireframe Aplikasi Kampus', 'Interaksi Manusia & Komputer', due(-1), true),
    ];
  }

  Future<List<Map<String, dynamic>>> fetchAnnouncements() async {
    await Future.delayed(delay);
    final now = DateTime.now();
    String ago(int days) => now.subtract(Duration(days: days)).toIso8601String();
    return [
      {
        'id': 1,
        'title': 'Jadwal UAS Semester Ganjil Telah Terbit',
        'body': 'Jadwal Ujian Akhir Semester dapat dilihat di portal akademik. Pastikan tidak ada jadwal yang bentrok dan segera laporkan ke bagian akademik paling lambat akhir pekan ini.',
        'author': 'Biro Akademik',
        'category': 'Akademik',
        'published_at': ago(0),
      },
      {
        'id': 2,
        'title': 'Pendaftaran Beasiswa Prestasi Dibuka',
        'body': 'Beasiswa prestasi untuk mahasiswa dengan IPK minimal 3,50 telah dibuka. Lengkapi berkas pendaftaran secara daring sebelum batas waktu yang ditentukan.',
        'author': 'Bagian Kemahasiswaan',
        'category': 'Beasiswa',
        'published_at': ago(1),
      },
      {
        'id': 3,
        'title': 'Seminar Nasional Teknologi Informasi 2026',
        'body': 'Ikuti seminar nasional bersama praktisi industri. Terbuka untuk seluruh mahasiswa, gratis, dan peserta mendapatkan sertifikat.',
        'author': 'HIMA Informatika',
        'category': 'Kegiatan',
        'published_at': ago(2),
      },
      {
        'id': 4,
        'title': 'Perawatan Jaringan Wi-Fi Kampus',
        'body': 'Akan dilakukan perawatan jaringan Wi-Fi gedung A dan B pada Sabtu pukul 22.00 sampai 02.00. Layanan internet mungkin terganggu sementara.',
        'author': 'UPT Teknologi Informasi',
        'category': 'Fasilitas',
        'published_at': ago(4),
      },
      {
        'id': 5,
        'title': 'Batas Akhir Pengisian KRS',
        'body': 'Pengisian dan perubahan KRS ditutup pada hari Jumat pukul 16.00. Mahasiswa yang belum mengisi KRS tidak dapat mengikuti perkuliahan.',
        'author': 'Biro Akademik',
        'category': 'Akademik',
        'published_at': ago(6),
      },
    ];
  }

  Map<String, dynamic> _course(int id, String code, String name, String lecturer,
      String room, int day, String start, String end) {
    return {
      'id': id,
      'code': code,
      'name': name,
      'lecturer': lecturer,
      'room': room,
      'day': day,
      'start_time': start,
      'end_time': end,
    };
  }

  Map<String, dynamic> _task(int id, String title, String course, String due, bool done) {
    return {
      'id': id,
      'title': title,
      'course_name': course,
      'due_date': due,
      'is_done': done,
    };
  }
}
