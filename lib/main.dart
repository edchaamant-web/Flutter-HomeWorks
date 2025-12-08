import 'package:flutter/material.dart';
import 'AddTasks.dart';
import 'AllTasks.dart';
import 'DoneTasks.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyApp> {
  int _boutonindex = 0;
  List<Widget> get _pages => [AddTasks(), AllTasks(), DoneTasks()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple, // تحديد اللون البنفسجي كثيم رئيسي
        scaffoldBackgroundColor: Colors.purple[50], // خلفية التطبيق
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple[400],
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: Colors.purple[800],
          unselectedItemColor: Colors.purple[200],
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text(_titlepage(_boutonindex))),
        body: IndexedStack(index: _boutonindex, children: _pages),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _boutonindex,
          onTap: (index) {
            setState(() {
              _boutonindex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Add Tasks'),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'All Tasks'),
            BottomNavigationBarItem(
              icon: Icon(Icons.task_alt_rounded),
              label: 'Complet Tasks',
            ),
          ],
        ),
      ),
    );
  }

  String _titlepage(int index) {
    switch (index) {
      case 0:
        return 'Add Tasks';
      case 1:
        return 'All Tasks';
      case 2:
        return 'All Tasks';
      default:
        return 'My App Pages';
    }
  }
}
