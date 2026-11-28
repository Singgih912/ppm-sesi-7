import 'package:flutter/material.dart';

import '../../domain/models/task.dart';
import '../core/app_theme.dart';
import '../core/widgets.dart';
import 'tasks_view_model.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key, required this.viewModel});

  final TasksViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading) return const LoadingView();
          if (viewModel.error != null) {
            return ErrorView(message: viewModel.error!, onRetry: viewModel.load);
          }

          final pending = viewModel.pendingTasks;
          final done = viewModel.doneTasks;

          return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              SectionHeader(title: 'Belum Selesai', count: pending.length),
              if (pending.isEmpty)
                const EmptyView(
                  icon: Icons.celebration_rounded,
                  title: 'Semua tugas selesai!',
                  subtitle: 'Kerja bagus, tidak ada tugas tertunda.',
                )
              else
                for (final task in pending) _TaskTile(task: task, viewModel: viewModel),
              SectionHeader(title: 'Selesai', count: done.length),
              if (done.isEmpty)
                const EmptyView(
                  icon: Icons.checklist_rounded,
                  title: 'Belum ada tugas selesai',
                  subtitle: 'Centang tugas untuk memindahkannya ke sini.',
                )
              else
                for (final task in done) _TaskTile(task: task, viewModel: viewModel),
            ],
          );
        },
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task, required this.viewModel});

  final Task task;
  final TasksViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final done = task.isDone;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: CheckboxListTile(
        value: done,
        onChanged: (_) => viewModel.toggleTask(task),
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: AppColors.seed,
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        title: Text(
          task.title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: done ? AppColors.muted : AppColors.ink,
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                task.courseName,
                style: const TextStyle(color: AppColors.muted, fontSize: 13),
              ),
              DueChip(dueDate: task.dueDate, done: done),
            ],
          ),
        ),
      ),
    );
  }
}
