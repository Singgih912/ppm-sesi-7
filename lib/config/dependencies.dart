import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/announcement_repository.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/campus_service.dart';

/// Daftar semua dependensi aplikasi untuk `MultiProvider`.
/// Urutan penting: Service dulu, baru Repository yang memakainya.
List<SingleChildWidget> get dependencyProviders => [
      Provider<CampusService>(create: (_) => CampusService()),
      Provider<ScheduleRepository>(
        create: (context) => ScheduleRepository(context.read<CampusService>()),
      ),
      ChangeNotifierProvider<TaskRepository>(
        create: (context) => TaskRepository(context.read<CampusService>()),
      ),
      Provider<AnnouncementRepository>(
        create: (context) =>
            AnnouncementRepository(context.read<CampusService>()),
      ),
    ];
