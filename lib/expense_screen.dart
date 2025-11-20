import 'package:expense_manager/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'model.dart';

class ExpenseEntryScreen extends StatefulWidget {
  final Expense? expense;

  const ExpenseEntryScreen({Key? key, this.expense}): super(key:key);

  @override
  _ExpenseEntryForm createState() => _ExpenseEntryForm();
}

class _ExpenseEntryForm extends State<ExpenseEntryScreen>{
  final TextEditingController _amount = TextEditingController();
  final TextEditingController _categoryIdController = TextEditingController();
  final TextEditingController _payeeController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();

  @override
  void initState(){
    super.initState();
    if (widget.expense != null) {
      _amount.text = widget.expense!.amount.toString();
      _categoryIdController.text = widget.expense!.category.name;
      _payeeController.text = widget.expense!.category.name;
      _noteController.text = widget.expense!.category.name;
      _dateController.text = widget.expense!.category.name;
      _tagController.text = widget.expense!.category.name;
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _saveExpense(BuildContext context) {
    final expense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: double.parse(_amount.text),
      category: _categoryIdController.text,
      payee: _payeeController.text,
      notes: _noteController.text,
      date: DateTime.parse(_dateController.text),
      tags: _tagController.text,
    );

    Provider.of<ExpenseProvider>(context, listen: false).addExpense(expense);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context){
    return(
      Scaffold(appBar: AppBar(title: Text('Expense Entry'),),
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
                        onPressed: () => _saveExpense(context),
                        child: Text('Save Expense'),
                      ),
                    ],
                  ),
                ),
              )
    );
  }
}