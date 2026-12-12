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
  TimeOfDay _selectedTime = TimeOfDay.now();

  bool _isTimeInitialized = false;

  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  Future<void> _selecteDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
        _dateController.text = '${date.day}/${date.month}/${date.year}';
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (time != null) {
      setState(() {
        _selectedTime = time;
        _timeController.text = time.format(context);
      });
    }
  }

  @override
  void initState() {
    super.initState();

    _dateController.text =
        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if(!_isTimeInitialized){
      _timeController.text = _selectedTime.format(context);
      _isTimeInitialized = true;
    }

    
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Date', style: TextStyles.sectionTitle),
          SizedBox(height: 8),
          TextFormField(
            style: TextStyles.bodyText,
            controller: _dateController,
            readOnly: true,
            onTap: _selecteDate,
            decoration: InputDecoration(
              hintText: 'Selecte date',
              suffixIcon: AppIcons.calendar,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: AppColors.background,
            ),
          ),
          SizedBox(height: 16,),
          Text('Time', style: TextStyles.sectionTitle),
          SizedBox(height: 8),
          TextFormField(
            style: TextStyles.bodyText,
            controller: _timeController,
            readOnly: true,
            onTap: _selectTime,
            decoration: InputDecoration(
              hintText: 'Select time',
              suffixIcon: AppIcons.clockIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: AppColors.background,
            ),
          ),
        ],
      ),
    );
  }
}
