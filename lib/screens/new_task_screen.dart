// lib/screens/new_task_screen.dart
import 'package:flutter/material.dart';
import '../models/task.dart';

class NewTaskScreen extends StatefulWidget {  final Function(Task) addTaskCallback;

const NewTaskScreen({super.key, required this.addTaskCallback});

@override
State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  // Controllers for input fields
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime _selectedDeadline = DateTime.now().add(const Duration(days: 1));

  // Function to handle the date picker
  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = now;
    final lastDate = DateTime(now.year + 5, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDeadline,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDeadline = pickedDate;
      });
    }
  }

  // Function to handle form submission
  void _submitTask() {
    final enteredTitle = _titleController.text.trim();
    final enteredDescription = _descriptionController.text.trim();

    // Requirement: Check if both fields are filled
    if (enteredTitle.isEmpty || enteredDescription.isEmpty) {
      // Requirement: Show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter both a Title and a Description.'),
          backgroundColor: Colors.red,
        ),
      );
      return; // DO NOT return to Home Screen
    }

    // Create the new task
    final newTask = Task(
      title: enteredTitle,
      description: enteredDescription,
      // FIX: Convert the DateTime object to a standardized String
      deadline: _selectedDeadline.toIso8601String(),
    );

    // Save the new task in state
    widget.addTaskCallback(newTask);

    // Requirement: Navigate User back to the Home Screen
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('✨ New Task'),
        // Requirement: Back arrow in App Bar is provided by default by Scaffold if pushed via Navigator.
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Input Box: Title
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            // Input Box: Description
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 20),

            // Input Box: Deadline
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Deadline: ${_selectedDeadline.month}/${_selectedDeadline.day}/${_selectedDeadline.year}',
                  ),
                ),
                TextButton(
                  onPressed: _presentDatePicker,
                  child: const Text('Select Date', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Requirement: Submit/Save button
            ElevatedButton(
              onPressed: _submitTask,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Submit Task',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
