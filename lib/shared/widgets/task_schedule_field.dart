import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/core/theme/app_icons.dart';
import 'package:taskflow/core/theme/text_styles.dart';

class TaskScheduleField extends StatefulWidget {
  const TaskScheduleField({super.key});

  @override
  State<TaskScheduleField> createState() => _TaskScheduleFieldState();
}

class _TaskScheduleFieldState extends State<TaskScheduleField> {

  DateTime _selectedDate = DateTime.now();
  final TextEditingController _dateController = TextEditingController();
  //TimeOfDay? _selectedTime = TimeOfDay.now();

  Future<void> _selecteDate() async{
    
    final DateTime? date = await showDatePicker(
      context: context, 
      initialDate: _selectedDate,
      firstDate: DateTime.now(), 
      lastDate: DateTime(2030)
    );

    if(date != null){
      setState(() {
        _selectedDate = date;
        _dateController.text = '${date.day}/${date.month}/${date.year}';
      });
    }

  }

  @override
  void initState() {
    super.initState();

    _dateController.text = '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}';
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Date', style: TextStyles.sectionTitle,),
          SizedBox(height: 8,),
          TextFormField(
            style: TextStyles.bodyText,
            controller: _dateController,
            readOnly: true,
            onTap: _selecteDate,
            decoration: InputDecoration(
              hintText: 'Selecte date',
              suffixIcon: AppIcons.calendar,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: AppColors.background
            ),
          )
        ],
      ),
    );
  }
}