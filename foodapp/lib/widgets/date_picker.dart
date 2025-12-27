import 'package:flutter/material.dart';
import 'package:foodapp/widgets/build_text_field.dart';

class DatePicker extends StatefulWidget {
  const DatePicker({super.key});

  @override
  State<DatePicker> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePicker> {
  DateTime? _selectedDate;

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // align left with label
      children: [
        BuildTextField(hint: _selectedDate == null
              ? "DD / MM / YYYY"
              : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
       onTap: (){_pickDate(context);},
       readOnly: true,
         ),
        SizedBox(height: 10),
      
      ],
    );
  }
}
