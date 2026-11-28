import '../../domain/models/announcement.dart';
import '../services/campus_service.dart';

/// REPOSITORY: sumber kebenaran pengumuman kampus.
class AnnouncementRepository {
  AnnouncementRepository(this._service);

  final CampusService _service;

  /// Pengumuman diurutkan dari yang terbaru.
  Future<List<Announcement>> getAnnouncements() async {
    final raw = await _service.fetchAnnouncements();
    return raw.map(Announcement.fromJson).toList()
      ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
  }
}
