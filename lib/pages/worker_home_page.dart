// lib/pages/worker_home_page.dart

import 'package:flutter/material.dart';
import '../models.dart';
import '../data_source.dart'; // Import ฐานข้อมูลจำลอง

class WorkerHomePage extends StatefulWidget {
  const WorkerHomePage({super.key});

  @override
  State<WorkerHomePage> createState() => _WorkerHomePageState();
}

class _WorkerHomePageState extends State<WorkerHomePage> {
  // ดึงข้อมูลงานจากฐานข้อมูลจำลอง
  final List<FarmTask> taskList = FarmDataRepository().taskList;

  // ฟังก์ชันจำลองการเลือกรูปและส่งงาน
  void _submitTask(FarmTask task) {
    // ในแอปจริง ส่วนนี้จะเรียกใช้ image_picker เพื่อเปิดกล้อง
    // แต่ในที่นี้เราจะจำลองโดยการใส่ URL รูปภาพ placeholder
    setState(() {
      task.completionImageUrl = 'https://placehold.co/600x400/a9d8b8/ffffff?text=Proof+of+Work';
      task.status = TaskStatus.submitted;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('ส่งงาน "${task.title}" เรียบร้อยแล้ว')),
    );
  }

  Widget _buildTaskActions(FarmTask task) {
    switch (task.status) {
      case TaskStatus.pending:
        return ElevatedButton(
          onPressed: () => _submitTask(task),
          child: const Text('ส่งงาน'),
        );
      case TaskStatus.submitted:
        return const Chip(label: Text('รอตรวจสอบ'), backgroundColor: Colors.orangeAccent);
      case TaskStatus.approved:
        return const Chip(label: Text('เสร็จสิ้น'), backgroundColor: Colors.greenAccent);
      case TaskStatus.rejected:
        return Chip(label: Text('ต้องแก้ไข'), backgroundColor: Colors.redAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final todaysTasks = taskList.where((task) => 
        task.dueDate.year == today.year &&
        task.dueDate.month == today.month &&
        task.dueDate.day == today.day).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการงานสำหรับวันนี้'),
      ),
      body: todaysTasks.isEmpty
          ? const Center(
              child: Text('ไม่มีงานสำหรับวันนี้', style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: todaysTasks.length,
              itemBuilder: (context, index) {
                final task = todaysTasks[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    title: Text(task.title),
                    trailing: _buildTaskActions(task),
                  ),
                );
              },
            ),
    );
  }
}
