import 'package:expense_manager/screens/project_screen.dart';
import 'package:expense_manager/screens/task_screen.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'providers/timeentry_provider.dart';
import 'screens/settings_screen.dart';

late final ValueNotifier<int> notifier;

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();

  runApp(MyApp(localStorage: localStorage));
}

class MyApp extends StatelessWidget {
  final LocalStorage localStorage;

  const MyApp({Key? key, required this.localStorage}): super(key:key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TimeEntryProvider>(
      create: (_) => TimeEntryProvider(storage: localStorage),
      child: MaterialApp(
        title: 'Time Tracking',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(),
          '/projects': (context) => ProjectsScreen(),
          '/tasks': (context) => TasksScreen(),
        },
      )
    );
  }
}
