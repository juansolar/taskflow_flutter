import 'package:taskflow/features/tasks/models/task.dart';

class TaskGroup {
  
  final String status;
  final List<Task> tasks;

  TaskGroup({required this.status, required this.tasks});
}