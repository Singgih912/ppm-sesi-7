# NusaKampus

Aplikasi kampus sederhana dengan Flutter, memakai arsitektur berlapis
(View, ViewModel, Repository, Service) sesuai panduan resmi Flutter.
Tugas Sesi 7 Pemrograman Mobile.

## Fitur

- **Beranda**: kuliah hari ini dan tugas yang belum selesai (gabungan `ScheduleRepository` dan `TaskRepository`). Di akhir pekan menampilkan jadwal Senin.
- **Jadwal**: jadwal kuliah per hari dengan `SegmentedButton` (Senin sampai Jumat).
- **Tugas**: `CheckboxListTile`; tugas yang dicentang pindah ke bagian Selesai.
- **Pengumuman**: daftar pengumuman kampus dari `AnnouncementRepository`.
- Badge jumlah tugas tertunda di tab Tugas, ikut berubah saat tugas dicentang.
- Loading, error (dengan tombol Coba Lagi), dan tampilan kosong di setiap halaman.

## Arsitektur

```
View (Screen)  ->  ViewModel  ->  Repository  ->  Service
```

| Lapisan | Tanggung jawab |
|---|---|
| Service | `CampusService`: simulasi server, data JSON contoh dengan `Future.delayed()`. |
| Repository | Mengubah JSON menjadi model, menjadi sumber kebenaran data. `TaskRepository` adalah `ChangeNotifier`. |
| ViewModel | `ChangeNotifier` per halaman dengan `isLoading`, `error`, dan `load()`. |
| View | Widget yang dibangun ulang lewat `ListenableBuilder`. |

Service dan semua repository didaftarkan di `config/dependencies.dart`
dengan `MultiProvider`, lalu diambil dengan `context.read()`.

Karena `TaskRepository` adalah `ChangeNotifier`, saat tugas dicentang di tab Tugas,
`HomeViewModel` dan `TasksViewModel` (yang mendengarkan repository) serta badge
di `NavigationBar` ikut diperbarui.

## Struktur folder

```
lib/
├── main.dart
├── app.dart
├── config/dependencies.dart
├── domain/models/        course.dart, task.dart, announcement.dart
├── data/
│   ├── services/         campus_service.dart
│   └── repositories/     schedule_, task_, announcement_repository.dart
└── ui/
    ├── core/             tema, widget bersama, utilitas tanggal
    ├── shell/            app_shell.dart (NavigationBar)
    ├── home/
    ├── schedule/
    ├── tasks/
    └── announcements/
test/
└── announcements_view_model_test.dart
```

## Cara menjalankan

```
flutter pub get
flutter run
flutter test
```

## Screenshot

### Beranda
![Beranda](screenshots/beranda.png)

### Jadwal
![Jadwal](screenshots/jadwal.png)

### Tugas
![Tugas](screenshots/tugas.png)

### Pengumuman
![Pengumuman](screenshots/pengumuman.png)

### Beranda sebelum tugas dicentang
![Beranda sebelum](screenshots/beranda-sebelum.png)

### Beranda sesudah tugas dicentang
![Beranda sesudah](screenshots/beranda-sesudah.png)

### Hasil `flutter test`
![Flutter test](screenshots/flutter-test.png)
