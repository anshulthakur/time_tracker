import '../providers/timeentry_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/model.dart';

class TimeEntryScreen extends StatefulWidget {
  final TimeEntry? timeEntry;

  const TimeEntryScreen({Key? key, this.timeEntry}): super(key:key);

  @override
  _TimeEntryForm createState() => _TimeEntryForm();
}

class _TimeEntryForm extends State<TimeEntryScreen>{
  final TextEditingController _amount = TextEditingController();
  final TextEditingController _categoryIdController = TextEditingController();
  final TextEditingController _payeeController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();


  @override
  void initState(){
    super.initState();
    if (widget.timeEntry != null) {
      _noteController.text = widget.timeEntry!.notes;
      _dateController.text = widget.timeEntry!.date;

    }
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _saveTimeEntry(BuildContext context) {
    final timeEntry = TimeEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: double.parse(_amount.text),
      category: _categoryIdController.text,
      payee: _payeeController.text,
      notes: _noteController.text,
      date: DateTime.parse(_dateController.text),
      tags: _tagController.text,
    );

    Provider.of<TimeEntryProvider>(context, listen: false).addTimeEntry(timeEntry);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context){
    return(
      Scaffold(appBar: AppBar(title: Text('TimeEntry Entry'),),
                body: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: <Widget>[
                      TextField(
                        controller: _amount,
                        decoration: InputDecoration(labelText: 'Amount'),
                        keyboardType: TextInputType.number,
                      ),
                      TextField(
                        controller: _categoryIdController,
                        decoration: InputDecoration(labelText: 'Category ID'),
                      ),
                      TextField(
                        controller: _payeeController,
                        decoration: InputDecoration(labelText: 'Payee'),
                      ),
                      TextField(
                        controller: _noteController,
                        decoration: InputDecoration(labelText: 'Note'),
                      ),
                      TextField(
                        controller: _dateController,
                        decoration: InputDecoration(labelText: 'Date'),
                        keyboardType: TextInputType.datetime,
                      ),
                      TextField(
                        controller: _tagController,
                        decoration: InputDecoration(labelText: 'Tag'),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => _saveTimeEntry(context),
                        child: Text('Save Entry'),
                      ),
                    ],
                  ),
                ),
              )
    );
  }
}