import 'package:flutter/material.dart';
import 'models/task.dart';
import 'screens/home_screen.dart';

void main(){
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: ThemeData( primarySwatch: Colors.deepPurple,
          useMaterial3: true),
      // the home is wrapped in this class for state management
      home: const TaskListWrapper(),
    );
  }
}
//state management wrapper
class TaskListWrapper extends StatefulWidget {
  const TaskListWrapper({super.key});

  @override
  State<TaskListWrapper> createState() => _TaskListWrapperState();
}

class _TaskListWrapperState extends State<TaskListWrapper> {
  //application state: List of Tasks
  List<Task> _tasks = [];

  //fucntion to add new task, updates state with new tasks added
void _addTask(Task task){
  setState((){
    _tasks.add(task);
  });
}
Widget build(BuildContext context) {
  //pass tasklist and addTask function to the Homescreen
  return HomeScreen(tasks: _tasks, addTaskCallback: _addTask,
  );
}
}