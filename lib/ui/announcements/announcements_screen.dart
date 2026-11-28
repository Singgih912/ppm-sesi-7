import 'package:flutter/material.dart';

import '../../domain/models/announcement.dart';
import '../core/app_theme.dart';
import '../core/date_utils.dart';
import '../core/widgets.dart';
import 'announcements_view_model.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key, required this.viewModel});

  final AnnouncementsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengumuman')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading) return const LoadingView();
          if (viewModel.error != null) {
            return ErrorView(message: viewModel.error!, onRetry: viewModel.load);
          }

          final items = viewModel.announcements;
          if (items.isEmpty) {
            return const EmptyView(
              icon: Icons.campaign_rounded,
              title: 'Belum ada pengumuman',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            itemCount: items.length,
            itemBuilder: (context, index) =>
                _AnnouncementCard(announcement: items[index]),
          );
        },
      ),
    );
  }
}

Color _categoryColor(String category) {
  switch (category) {
    case 'Akademik':
      return const Color(0xFF4F46E5);
    case 'Beasiswa':
      return const Color(0xFF059669);
    case 'Kegiatan':
      return const Color(0xFFDB2777);
    case 'Fasilitas':
      return const Color(0xFFD97706);
    default:
      return AppColors.muted;
  }
}

IconData _categoryIcon(String category) {
  switch (category) {
    case 'Akademik':
      return Icons.school_rounded;
    case 'Beasiswa':
      return Icons.workspace_premium_rounded;
    case 'Kegiatan':
      return Icons.event_rounded;
    case 'Fasilitas':
      return Icons.build_circle_rounded;
    default:
      return Icons.campaign_rounded;
  }
}

class _AnnouncementCard extends StatelessWidget {
  const _AnnouncementCard({required this.announcement});

  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(announcement.category);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: color.withAlpha(30),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_categoryIcon(announcement.category), size: 14, color: color),
                      const SizedBox(width: 5),
                      Text(
                        announcement.category,
                        style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  formatShortDate(announcement.publishedAt),
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              announcement.title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              announcement.body,
              style: const TextStyle(
                color: AppColors.muted,
                height: 1.45,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.account_circle_rounded, size: 18, color: AppColors.muted),
                const SizedBox(width: 6),
                Text(
                  announcement.author,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
