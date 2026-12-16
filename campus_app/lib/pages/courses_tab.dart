import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../models/course.dart';

class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: sampleCourses.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final course = sampleCourses[index];
        return ListTile(
          title: Text('${course.code} — ${course.title}'),
          subtitle: Text(course.instructor),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/courses/${course.id}'),
        );
      },
    );
  }
}