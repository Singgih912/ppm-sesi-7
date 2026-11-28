import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/announcement_repository.dart';
import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../announcements/announcements_screen.dart';
import '../announcements/announcements_view_model.dart';
import '../home/home_screen.dart';
import '../home/home_view_model.dart';
import '../schedule/schedule_screen.dart';
import '../schedule/schedule_view_model.dart';
import '../tasks/tasks_screen.dart';
import '../tasks/tasks_view_model.dart';

/// Kerangka aplikasi: satu NavigationBar untuk 4 halaman.
/// ViewModel dibuat di sini (repository diambil dengan `context.read()`),
/// lalu `load()` dipanggil sekali saat aplikasi dibuka.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final TaskRepository _taskRepository;
  late final HomeViewModel _homeViewModel;
  late final ScheduleViewModel _scheduleViewModel;
  late final TasksViewModel _tasksViewModel;
  late final AnnouncementsViewModel _announcementsViewModel;

  int _index = 0;

  @override
  void initState() {
    super.initState();
    final scheduleRepository = context.read<ScheduleRepository>();
    _taskRepository = context.read<TaskRepository>();
    final announcementRepository = context.read<AnnouncementRepository>();

    _homeViewModel = HomeViewModel(
      scheduleRepository: scheduleRepository,
      taskRepository: _taskRepository,
    )..load();
    _scheduleViewModel = ScheduleViewModel(scheduleRepository)..load();
    _tasksViewModel = TasksViewModel(_taskRepository)..load();
    _announcementsViewModel = AnnouncementsViewModel(announcementRepository)
      ..load();
  }

  @override
  void dispose() {
    _homeViewModel.dispose();
    _scheduleViewModel.dispose();
    _tasksViewModel.dispose();
    _announcementsViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(viewModel: _homeViewModel),
          ScheduleScreen(viewModel: _scheduleViewModel),
          TasksScreen(viewModel: _tasksViewModel),
          AnnouncementsScreen(viewModel: _announcementsViewModel),
        ],
      ),
      // Badge di tab Tugas ikut berubah karena TaskRepository adalah Listenable.
      bottomNavigationBar: ListenableBuilder(
        listenable: _taskRepository,
        builder: (context, _) {
          final pending = _taskRepository.pendingCount;
          return NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Beranda',
              ),
              const NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month_rounded),
                label: 'Jadwal',
              ),
              NavigationDestination(
                icon: Badge.count(
                  count: pending,
                  isLabelVisible: pending > 0,
                  child: const Icon(Icons.checklist_outlined),
                ),
                selectedIcon: Badge.count(
                  count: pending,
                  isLabelVisible: pending > 0,
                  child: const Icon(Icons.checklist_rounded),
                ),
                label: 'Tugas',
              ),
              const NavigationDestination(
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign_rounded),
                label: 'Pengumuman',
              ),
            ],
          );
        },
      ),
    );
  }
}
