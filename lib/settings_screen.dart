import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {

  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsState();
}

class _SettingsState extends State<SettingsScreen> {
  List<String> _categories = [];
  List<String> _tags = [];
  
  @override
  Widget build(BuildContext context){
    return Container(
      padding: EdgeInsets.all(5),
      child: Column(
        children: [
          Text('Settings screen'),
        ],
      ),
    );
  }
}