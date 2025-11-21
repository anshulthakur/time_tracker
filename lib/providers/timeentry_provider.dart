import '../models/model.dart';
import 'package:flutter/widgets.dart';
import 'package:localstorage/localstorage.dart';
import 'dart:convert';

class TimeEntryProvider with ChangeNotifier {
  final LocalStorage storage;

  List<TimeEntry> _entries = [];

  List<TimeEntry> get entries => _entries;

  TimeEntryProvider({required this.storage}) {
    _loadTimeEntriesFromStorage();
  }

  void _loadTimeEntriesFromStorage() async{
    var data = localStorage.getItem("expenses");
    if (data != null) {
      _entries = List<TimeEntry>.from((jsonDecode(data) as List)
                  .map((item) => TimeEntry.fromJson(item as Map<String, dynamic>)));
      notifyListeners();
    }
  }

  void _saveTimeEntriesToStorage() {
    storage.setItem("expenses", 
                    jsonEncode(_entries.map((expense) => expense.toJson()).toList())
                    );
  }

  void addTimeEntry(TimeEntry expense) {
    _entries.add(expense);
    _saveTimeEntriesToStorage();
    notifyListeners();
  }

  void deleteTimeEntry(TimeEntry expense) {
    _entries.removeWhere((element) => element.id == expense.id);
    _saveTimeEntriesToStorage();
    notifyListeners();
  }

  void addOrUpdateTimeEntry(TimeEntry expense) {
    var index = _entries.indexWhere((element) => element.id == expense.id);
    if (index != -1) {
      _entries[index] = expense;
    } else {
      _entries.add(expense);
    }
    _saveTimeEntriesToStorage();
    notifyListeners();
  }
}