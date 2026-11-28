import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/date_utils.dart';
import '../core/widgets.dart';
import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        if (viewModel.isLoading) return const LoadingView();
        if (viewModel.error != null) {
          return ErrorView(message: viewModel.error!, onRetry: viewModel.load);
        }

        final courses = viewModel.todayCourses;
        final tasks = viewModel.pendingTasks;

        return ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            _Header(
              courseCount: courses.length,
              taskCount: tasks.length,
              coursesLabel: viewModel.isWeekend ? 'Kuliah Senin' : 'Kuliah hari ini',
            ),
            SectionHeader(title: viewModel.coursesTitle, count: courses.length),
            if (courses.isEmpty)
              const EmptyView(
                icon: Icons.free_breakfast_rounded,
                title: 'Tidak ada kuliah',
                subtitle: 'Nikmati waktu luangmu.',
              )
            else
              for (final course in courses) CourseCard(course: course),
            SectionHeader(title: 'Tugas Belum Selesai', count: tasks.length),
            if (tasks.isEmpty)
              const EmptyView(
                icon: Icons.celebration_rounded,
                title: 'Semua tugas selesai!',
                subtitle: 'Kerja bagus, tidak ada tugas tertunda.',
              )
            else
              for (final task in tasks)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: AppCard(
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.seed.withAlpha(28),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.assignment_rounded,
                            color: AppColors.seed,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                task.courseName,
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        DueChip(dueDate: task.dueDate),
                      ],
                    ),
                  ),
                ),
          ],
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.courseCount,
    required this.taskCount,
    required this.coursesLabel,
  });

  final int courseCount;
  final int taskCount;
  final String coursesLabel;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.fromLTRB(20, topPadding + 24, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.gradientStart, AppColors.gradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Halo, Restu Singgih 👋',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            formatLongDate(DateTime.now()),
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  icon: Icons.menu_book_rounded,
                  value: '$courseCount',
                  label: coursesLabel,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatTile(
                  icon: Icons.pending_actions_rounded,
                  value: '$taskCount',
                  label: 'Tugas tertunda',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(40),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}