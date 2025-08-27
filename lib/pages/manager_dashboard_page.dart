// lib/pages/manager_dashboard_page.dart

import 'package:flutter/material.dart';
import '../models.dart';
import '../data_source.dart'; // Import ฐานข้อมูลจำลอง
import 'add_task_page.dart';
import 'task_image_viewer_page.dart'; // Import หน้าดูรูป

class ManagerDashboardPage extends StatefulWidget {
  const ManagerDashboardPage({super.key});

  @override
  State<ManagerDashboardPage> createState() => _ManagerDashboardPageState();
}

class _ManagerDashboardPageState extends State<ManagerDashboardPage> {
  // ดึงข้อมูลจากฐานข้อมูลจำลอง
  final List<FarmTask> taskList = FarmDataRepository().taskList;

  Widget _buildStatusChip(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return const Chip(
          label: Text('ยังไม่ทำ'),
          backgroundColor: Colors.grey,
        );
      case TaskStatus.submitted:
        return const Chip(
          label: Text('รอตรวจ'),
          backgroundColor: Colors.orangeAccent,
        );
      case TaskStatus.approved:
        return const Chip(
          label: Text('ยืนยันแล้ว'),
          backgroundColor: Colors.greenAccent,
        );
      case TaskStatus.rejected:
        return const Chip(
          label: Text('ปฏิเสธ'),
          backgroundColor: Colors.redAccent,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingTasks = taskList
        .where((t) => t.status == TaskStatus.pending)
        .length;
    final completedTasks = taskList
        .where((t) => t.status == TaskStatus.approved)
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('แดชบอร์ดภาพรวมงาน')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Card(
                    child: ListTile(
                      title: Text('งานที่ต้องทำ'),
                      trailing: Text(
                        '$pendingTasks',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    child: ListTile(
                      title: Text('งานที่เสร็จแล้ว'),
                      trailing: Text(
                        '$completedTasks',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'รายการงานทั้งหมด',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: taskList.length,
              itemBuilder: (context, index) {
                final task = taskList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: task.completionImageUrl != null
                        ? GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TaskImageViewerPage(
                                  imageUrl: task.completionImageUrl!,
                                ),
                              ),
                            ),
                            child: Image.network(
                              task.completionImageUrl!,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const SizedBox(
                            width: 50,
                            height: 50,
                            child: Icon(Icons.image_not_supported),
                          ),
                    title: Text(task.title),
                    subtitle: _buildStatusChip(task.status),
                    trailing: task.status == TaskStatus.submitted
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                                tooltip: 'ยืนยันงาน',
                                onPressed: () => setState(
                                  () => task.status = TaskStatus.approved,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                                tooltip: 'ปฏิเสธงาน',
                                onPressed: () => setState(
                                  () => task.status = TaskStatus.rejected,
                                ),
                              ),
                            ],
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push<FarmTask>(
            context,
            MaterialPageRoute(builder: (context) => AddTaskPage()),
          );
          if (newTask != null) {
            setState(() {
              taskList.add(newTask);
            });
          }
        },
        tooltip: 'สร้างงานใหม่',
        child: const Icon(Icons.add),
      ),
    );
  }
}
