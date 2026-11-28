import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

/// Service palsu: data tetap dan tanpa jeda, bisa dipaksa gagal.
class _FakeCampusService extends CampusService {
  _FakeCampusService({this.shouldFail = false}) : super(delay: Duration.zero);

  final bool shouldFail;

  @override
  Future<List<Map<String, dynamic>>> fetchAnnouncements() async {
    if (shouldFail) throw Exception('Tidak ada koneksi');
    return [
      {
        'id': 1,
        'title': 'Pengumuman Lama',
        'body': 'Isi lama',
        'author': 'Akademik',
        'category': 'Akademik',
        'published_at': '2026-11-01T08:00:00',
      },
      {
        'id': 2,
        'title': 'Pengumuman Baru',
        'body': 'Isi baru',
        'author': 'Kemahasiswaan',
        'category': 'Beasiswa',
        'published_at': '2026-11-20T08:00:00',
      },
    ];
  }
}

void main() {
  group('AnnouncementsViewModel', () {
    test('awalnya isLoading true dan daftar kosong', () {
      final vm = AnnouncementsViewModel(
        AnnouncementRepository(_FakeCampusService()),
      );

      expect(vm.isLoading, isTrue);
      expect(vm.error, isNull);
      expect(vm.announcements, isEmpty);
    });

    test('load() berhasil mengisi daftar, terbaru di atas', () async {
      final vm = AnnouncementsViewModel(
        AnnouncementRepository(_FakeCampusService()),
      );

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.announcements, hasLength(2));
      expect(vm.announcements.first.title, 'Pengumuman Baru');
    });

    test('load() gagal mengisi error dan daftar tetap kosong', () async {
      final vm = AnnouncementsViewModel(
        AnnouncementRepository(_FakeCampusService(shouldFail: true)),
      );

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNotNull);
      expect(vm.announcements, isEmpty);
    });

    test('load() memberi tahu listener', () async {
      final vm = AnnouncementsViewModel(
        AnnouncementRepository(_FakeCampusService()),
      );
      var notifyCount = 0;
      vm.addListener(() => notifyCount++);

      await vm.load();

      // Sekali saat mulai loading, sekali saat selesai.
      expect(notifyCount, 2);
    });
  });
}
