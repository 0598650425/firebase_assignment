import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController taskTitleController = TextEditingController();

  Future<void> _addTask() async {
    if (taskTitleController.text.isNotEmpty) {
      await FirebaseFirestore.instance.collection('tasks').add({
        'title': taskTitleController.text,
        'status': false,
        'createdAt': DateTime.now(),
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة مهمة جديدة')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: taskTitleController,
              decoration: const InputDecoration(
                labelText: 'اسم المهمة',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addTask,
              child: const Text('إضافة'),
            ),
          ],
        ),
      ),
    );
  }
}
