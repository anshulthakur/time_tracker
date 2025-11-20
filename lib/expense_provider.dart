import 'model.dart';
import 'package:flutter/widgets.dart';
import 'package:localstorage/localstorage.dart';
import 'dart:convert';

class ExpenseProvider with ChangeNotifier {
  final LocalStorage storage;

  List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  ExpenseProvider({required this.storage}) {
    _loadExpensesFromStorage();
  }

  void _loadExpensesFromStorage() async{
    var data = localStorage.getItem("expenses");
    if (data != null) {
      _expenses = List<Expense>.from((jsonDecode(data) as List)
                  .map((item) => Expense.fromJson(item as Map<String, dynamic>)));
      notifyListeners();
    }
  }

  void _saveExpensesToStorage() {
    storage.setItem("expenses", 
                    jsonEncode(_expenses.map((expense) => expense.toJson()).toList())
                    );
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpensesToStorage();
    notifyListeners();
  }

  void deleteExpense(Expense expense) {
    _expenses.removeWhere((element) => element.id == expense.id);
    _saveExpensesToStorage();
    notifyListeners();
  }

  void addOrUpdateExpense(Expense expense) {
    var index = _expenses.indexWhere((element) => element.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
    } else {
      _expenses.add(expense);
    }
    _saveExpensesToStorage();
    notifyListeners();
  }
}