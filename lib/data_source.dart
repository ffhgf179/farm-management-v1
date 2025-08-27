// lib/data_source.dart

import 'models.dart';

// คลาสนี้ทำหน้าที่เป็น Singleton เพื่อจำลองฐานข้อมูลกลาง
// ทำให้ทุกหน้าในแอปใช้ข้อมูลชุดเดียวกัน
class FarmDataRepository {
  // ทำให้มี instance ของคลาสนี้เพียงอันเดียวในแอป
  static final FarmDataRepository _instance = FarmDataRepository._internal();
  factory FarmDataRepository() {
    return _instance;
  }
  FarmDataRepository._internal();

  // ข้อมูลสัตว์ (ยังคงเดิม)
  final List<Animal> animalList = [
    Animal(
      id: 'C001',
      name: 'เจริญ',
      species: 'โค',
      breed: 'บราห์มัน',
      birthDate: DateTime(2023, 1, 15),
      birthWeight: 35.0,
      weightHistory: [WeightLog(date: DateTime(2024, 8, 15), weight: 250.5)],
      sireId: 'S010',
      initialCost: 15000,
      healthHistory: [
        HealthEvent(
          date: DateTime(2023, 2, 20),
          eventType: 'Vaccination',
          cost: 200.50,
        ),
      ],
    ),
    Animal(
      id: 'C002',
      name: 'มั่งมี',
      species: 'โค',
      breed: 'แองกัส',
      birthDate: DateTime(2023, 3, 20),
      birthWeight: 32.5,
      weightHistory: [WeightLog(date: DateTime(2024, 8, 15), weight: 280.0)],
      sireId: 'S012',
      initialCost: 12500.00,
    ),
    Animal(
      id: 'G001',
      name: 'นำโชค',
      species: 'แพะ',
      breed: 'บอร์',
      birthDate: DateTime(2024, 2, 10),
      birthWeight: 4.5,
      weightHistory: [WeightLog(date: DateTime(2024, 8, 15), weight: 35.0)],
      initialCost: 3500.75,
    ),
  ];

  // ข้อมูลงาน
  final List<FarmTask> taskList = [
    FarmTask(
      id: 'T01',
      title: 'ให้อาหารโคขุนคอก A',
      dueDate: DateTime.now(),
      assignedTo: '',
    ),
    FarmTask(
      id: 'T02',
      title: 'ล้างทำความสะอาดโรงเรือนแพะ',
      dueDate: DateTime.now(),
      assignedTo: '',
    ),
    FarmTask(
      id: 'T03',
      title: 'ฉีดวัคซีนรวมฝูงแกะ',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      assignedTo: '',
    ),
    FarmTask(
      id: 'T04',
      title: 'ซ่อมรั้วแปลงหญ้าที่ 3',
      dueDate: DateTime.now(),
      status: TaskStatus.approved,
      assignedTo: '',
    ),
  ];
}
