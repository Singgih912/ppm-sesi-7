import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/date_utils.dart';
import '../core/widgets.dart';
import 'schedule_view_model.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key, required this.viewModel});

  final ScheduleViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading) return const LoadingView();
          if (viewModel.error != null) {
            return ErrorView(message: viewModel.error!, onRetry: viewModel.load);
          }

          final courses = viewModel.coursesForSelectedDay;

          return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: 1, label: Text('Sen')),
                      ButtonSegment(value: 2, label: Text('Sel')),
                      ButtonSegment(value: 3, label: Text('Rab')),
                      ButtonSegment(value: 4, label: Text('Kam')),
                      ButtonSegment(value: 5, label: Text('Jum')),
                    ],
                    selected: {viewModel.selectedDay},
                    onSelectionChanged: (selection) =>
                        viewModel.selectDay(selection.first),
                  ),
                ),
              ),
              SectionHeader(
                title: dayName(viewModel.selectedDay),
                count: courses.length,
              ),
              if (courses.isEmpty)
                const EmptyView(
                  icon: Icons.event_available_rounded,
                  title: 'Tidak ada kuliah',
                  subtitle: 'Hari ini kosong. Waktunya istirahat.',
                )
              else
                for (final course in courses) CourseCard(course: course),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Total ${courses.length} mata kuliah pada hari ${dayName(viewModel.selectedDay)}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
