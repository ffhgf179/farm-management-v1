// lib/models.dart

// --- Models ---
class WeightLog {
  final DateTime date;
  final double weight;
  WeightLog({required this.date, required this.weight});
}

class HealthEvent {
  final DateTime date;
  final String eventType;
  final String description;
  final double cost;
  HealthEvent({
    required this.date,
    required this.eventType,
    this.description = '',
    this.cost = 0.0,
  });
}

class CostEvent {
  final DateTime date;
  final String category;
  final String description;
  final double amount;
  CostEvent({
    required this.date,
    required this.category,
    this.description = '',
    required this.amount,
  });
}

// --- อัปเดต FarmTask Model ---
enum TaskStatus { pending, submitted, approved, rejected }

class FarmTask {
  final String id;
  final String title;
  final DateTime dueDate;
  TaskStatus status;
  String? completionImageUrl; // สำหรับเก็บ URL รูปภาพ

  FarmTask({
    required this.id,
    required this.title,
    required this.dueDate,
    this.status = TaskStatus.pending,
    this.completionImageUrl,
    required String assignedTo,
  });
}

class Animal {
  final String id;
  final String name;
  final String species;
  final String breed;
  final DateTime birthDate;
  final String? sireId;
  final String? damId;
  final double birthWeight;
  final List<WeightLog> weightHistory;
  final List<HealthEvent> healthHistory;
  final List<CostEvent> costHistory;
  final double initialCost;

  Animal({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.birthDate,
    required this.birthWeight,
    this.sireId,
    this.damId,
    this.weightHistory = const [],
    this.healthHistory = const [],
    this.costHistory = const [],
    this.initialCost = 0.0,
  });

  int get ageInDays {
    if (birthDate.isAfter(DateTime.now())) return 0;
    return DateTime.now().difference(birthDate).inDays;
  }

  double get currentWeight {
    if (weightHistory.isEmpty) return birthWeight;
    var sortedHistory = List<WeightLog>.from(weightHistory);
    sortedHistory.sort((a, b) => b.date.compareTo(a.date));
    return sortedHistory.first.weight;
  }

  double get accumulatedCost {
    double total = initialCost;
    total += healthHistory.fold(0, (sum, event) => sum + event.cost);
    total += costHistory.fold(0, (sum, event) => sum + event.amount);
    return total;
  }

  double get averageDailyGain {
    if (ageInDays <= 0) return 0;
    double weightGain = currentWeight - birthWeight;
    if (weightGain < 0) return 0;
    return weightGain / ageInDays;
  }

  double get profitabilityScore {
    if (accumulatedCost <= 0) return 0;
    return (averageDailyGain / accumulatedCost) * 1000;
  }

  Animal copyWith({
    List<WeightLog>? weightHistory,
    List<HealthEvent>? healthHistory,
    List<CostEvent>? costHistory,
  }) {
    return Animal(
      id: id,
      name: name,
      species: species,
      breed: breed,
      birthDate: birthDate,
      birthWeight: birthWeight,
      sireId: sireId,
      damId: damId,
      initialCost: initialCost,
      weightHistory: weightHistory ?? this.weightHistory,
      healthHistory: healthHistory ?? this.healthHistory,
      costHistory: costHistory ?? this.costHistory,
    );
  }
}

class SirePerformance {
  final String sireId;
  final double averageAdg;
  final int offspringCount;

  SirePerformance({
    required this.sireId,
    required this.averageAdg,
    required this.offspringCount,
  });
}
