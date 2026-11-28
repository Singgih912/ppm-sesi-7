import 'package:flutter/foundation.dart';

import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';

/// VIEWMODEL Pengumuman: memuat daftar pengumuman dari repository.
class AnnouncementsViewModel extends ChangeNotifier {
  AnnouncementsViewModel(this._repository);

  final AnnouncementRepository _repository;

  bool _isLoading = true;
  String? _error;
  List<Announcement> _announcements = [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Announcement> get announcements => _announcements;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _announcements = await _repository.getAnnouncements();
    } catch (_) {
      _error = 'Gagal memuat pengumuman. Periksa koneksi internet lalu coba lagi.';
    }

    _isLoading = false;
    notifyListeners();
  }
}
