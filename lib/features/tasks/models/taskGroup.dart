import 'package:taskflow/features/tasks/models/task.dart';

class Taskgroup {
  
  final String status;
  final List<Task> tasks;

  Taskgroup({required this.status, required this.tasks});
}