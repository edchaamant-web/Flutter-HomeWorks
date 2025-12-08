import 'package:flutter/material.dart';
import 'MyTasks.dart'; // استدعاء الملف الذي يحتوي على tasks و doneTasks

class AllTasks extends StatefulWidget {
  @override
  State<AllTasks> createState() => _AllTasksState();
}

class _AllTasksState extends State<AllTasks> {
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
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final reversedIndex = tasks.length - 1 - index;
              return Card(
                color: Colors.purple[50],
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: Icon(Icons.task, color: Colors.purple[300]),
                  title: Text(
                    tasks[reversedIndex],
                    style: TextStyle(color: Colors.purple[900]),
                  ),
                  // عند الضغط على المهمة نفسها
                  onTap: () {
                    setState(() {
                      Done.add(
                        tasks[reversedIndex],
                      ); // نقل المهمة إلى قائمة المنجزة
                      tasks.removeAt(reversedIndex); // حذف من القائمة الأصلية
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Task marked as done!'),
                        backgroundColor: Colors.green[300],
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  // زر الحذف
                  trailing: IconButton(
                    icon: Icon(
                      Icons.delete,
                      color: const Color.fromARGB(255, 168, 54, 244),
                    ),
                    onPressed: () {
                      setState(() {
                        tasks.removeAt(reversedIndex); // حذف المهمة
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Task deleted!'),
                          backgroundColor: Colors.red[300],
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
  }
}
