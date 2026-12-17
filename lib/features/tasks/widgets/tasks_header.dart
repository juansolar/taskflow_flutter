import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class TasksHeader extends StatefulWidget {
  const TasksHeader({super.key});

  @override
  State<TasksHeader> createState() => _TasksHeaderState();
}

class _TasksHeaderState extends State<TasksHeader> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("To-Do List", style: TextStyles.sectionTitle),
            FilterTasks(filters: ['All', 'Completed', 'Pending', 'Expired'], selectedFilter: "All",),
          ],
        ),
        SearchTask()
      ],
    );
  }
}

class SearchTask extends StatelessWidget {
  
  const SearchTask({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        icon: Icon(AppIcons.search),
        hint: Text("Search Task")
      ),
    );
  }
}

class FilterTasks extends StatelessWidget {

  final List<String> _filters;
  final String _selectedFilter;

  const FilterTasks({super.key, required this._filters, required this._selectedFilter});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(

      ),
      child: DropdownButton<String>(
        value: _selectedFilter,
        items: _filters.map((option) {
          return DropdownMenuItem<String>(value: option, child: Text(option));
        }).toList(),
        onChanged: (value) {},
      ),
    );
  }
}
