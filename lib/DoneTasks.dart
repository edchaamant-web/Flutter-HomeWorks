import 'package:flutter/material.dart';
import 'MyTasks.dart';

class DoneTasks extends StatefulWidget {
  @override
  State<DoneTasks> createState() => _DoneTasksState();
}

class _DoneTasksState extends State<DoneTasks> {
  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? Center(
            child: Text(
              'No tasks available',
              style: TextStyle(fontSize: 18, color: Colors.purple[400]),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: Done.length,
            itemBuilder: (context, index) {
              // حساب الفهرس المعكوس
              final reversedIndex = Done.length - 1 - index;

              return Card(
                color: Colors.purple[50],
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: Icon(
                    Icons.task_alt_rounded,
                    color: Colors.purple[300],
                  ),
                  title: Text(
                    Done[reversedIndex], // استخدم الفهرس المعكوس
                    style: TextStyle(color: Colors.purple[900]),
                  ),
                ),
              );
            },
          );
  }
}
