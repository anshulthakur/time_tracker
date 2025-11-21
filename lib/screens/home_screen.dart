import "package:flutter/material.dart";
import 'package:provider/provider.dart';
import "package:expense_manager/providers/timeentry_provider.dart";
import "package:expense_manager/screens/timeentry_screen.dart";


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose(){
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Time Tracking'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        bottom: TabBar(tabs: [
          Tab(text: "All Entries"),
          Tab(text: "Grouped by Projects")
        ],
        controller: _tabController,
        indicatorColor: Colors.white,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,)
      ),
      drawer: Drawer(
        child: ListView(
          children: <Widget>[
            DrawerHeader(child: Text('Menu',
            style: TextStyle(color: Colors.white, fontSize:24)),
            ),
            ListTile(title: Text("Manage Projects"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/projects');
              },
            ),
            ListTile(title: Text("Manage Tasks"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/tasks');
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildAllEntries(context),
          buildEntriesByProjects(context),
        ]
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, 
                            MaterialPageRoute(builder: (context) => TimeEntryScreen())),
        tooltip: 'Add time entry',
        child: Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  Widget buildAllEntries(BuildContext context) {
    return Consumer<TimeEntryProvider>(
      builder: (context, provider, child){
        if(provider.entries.isEmpty) {
          return Center(
            child: Text("Click the + button to create time entry",
                      style: TextStyle(color: Colors.grey[600], fontSize: 18)),
          );
        }

        // Show all entries
        
      }
    );
  }
}
