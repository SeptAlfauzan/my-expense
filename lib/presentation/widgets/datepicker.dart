import 'package:flutter/material.dart';
import 'package:myexpense/core/datetime_extension.dart';

class DatePicker extends StatefulWidget {
  final DateTime? date;
  final Function(DateTime) onChange;
  const DatePicker({super.key, this.date, required this.onChange});

  @override
  State<DatePicker> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePicker> {
  DateTime? _selectedDateTime;

  Future<void> _pickDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate == null) return; // User canceled

    setState(() {
      _selectedDateTime = pickedDate;
    });
    widget.onChange(pickedDate);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _selectedDateTime = widget.date;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => _pickDateTime(context),
      title: Text(
        _selectedDateTime == null
            ? 'Select date'
            : _selectedDateTime!.toShortFormat(),
      ),
      trailing: Icon(Icons.calendar_month),
    );
  }
}
