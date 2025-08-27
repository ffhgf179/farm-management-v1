// lib/pages/add_task_page.dart

import 'package:flutter/material.dart';
import '../models.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _assignedToController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      final newTask = FarmTask(
        id: DateTime.now().millisecondsSinceEpoch
            .toString(), // Generate a unique ID
        title: _titleController.text,
        assignedTo: _assignedToController.text.isNotEmpty
            ? _assignedToController.text
            : 'ทุกคน',
        dueDate: _selectedDate,
      );
      Navigator.pop(context, newTask);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('สร้างงานใหม่')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: <Widget>[
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'ชื่องาน'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'กรุณาใส่ชื่องาน';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _assignedToController,
              decoration: const InputDecoration(
                labelText: 'มอบหมายให้ (ถ้าไม่ระบุจะหมายถึงทุกคน)',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'กำหนดส่ง: ${_selectedDate.toLocal().toString().split(' ')[0]}',
                  ),
                ),
                ElevatedButton(
                  onPressed: () => _selectDate(context),
                  child: const Text('เลือกวันที่'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveForm,
              child: const Text('บันทึกงาน'),
            ),
          ],
        ),
      ),
    );
  }
}
