import 'package:flutter/material.dart';
import '../models/task.dart';
import 'new_task_screen.dart';

class HomeScreen extends StatelessWidget {

  final List<Task> tasks;final Function(Task) addTaskCallback;

  HomeScreen({super.key, required this.tasks,
    required this.addTaskCallback});

  //function to go to NewTaskScreen

  void _navigateToAddScreen(BuildContext context){
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => NewTaskScreen(addTaskCallback: addTaskCallback,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //returns the scaffold with the app bar and body
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      //if tasks are empty then displays message
      body: tasks.isEmpty?
      const Center(
        child: Text('No tasks yet',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          :ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index){
          final task = tasks[index];
          // Parse the deadline string to a DateTime object
          final deadlineDate = DateTime.parse(task.deadline);
          return ListTile(
            title: Text(task.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(task.description),
            trailing: Text(
              // Simple formatting for the deadline
              // Use the parsed DateTime object
              'Due: ${deadlineDate.month}/${deadlineDate.day}',
              style: TextStyle(color: Theme.of(context).primaryColor),
            ),
          );
        },
      ),
      // Requirement: Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddScreen(context),
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
