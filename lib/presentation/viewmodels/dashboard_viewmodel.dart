import 'package:flutter/material.dart';
import '../../domain/entities/consumption_entity.dart';
import '../../domain/repositories/consumption_repository.dart';

class MeterModel {
  final String id;
  final String name;
  final IconData icon;
  bool isOn;

  MeterModel({
    required this.id,
    required this.name,
    required this.icon,
    this.isOn = true,
  });
}

class DashboardViewModel extends ChangeNotifier {
  final ConsumptionRepository _repository;
  ConsumptionEntity? _data;
  
  final List<MeterModel> _meters = [
    MeterModel(id: "1", name: "Aire Acond.", icon: Icons.ac_unit),
    MeterModel(id: "2", name: "Cocina", icon: Icons.kitchen, isOn: false),
  ];

  DashboardViewModel(this._repository) {
    _repository.getConsumption().listen((data) {
      _data = data;
      notifyListeners();
    });
  }

  ConsumptionEntity? get data => _data;
  List<MeterModel> get meters => _meters;

  void addMeter(String name, IconData icon) {
    _meters.add(MeterModel(
      id: DateTime.now().toString(),
      name: name,
      icon: icon,
    ));
    notifyListeners();
  }

  void toggleMeter(int index) {
    _meters[index].isOn = !_meters[index].isOn;
    notifyListeners();
  }
  
  String get levelIcon {
    if (_data == null) return "mdi:help";
    switch (_data!.level) {
      case ConsumptionLevel.efficient: return "mdi:check-circle";
      case ConsumptionLevel.moderate: return "mdi:alert-circle-outline";
      case ConsumptionLevel.elevated: return "mdi:alert-decagram";
    }
  }

  Color get levelColor {
    if (_data == null) return Colors.grey;
    switch (_data!.level) {
      case ConsumptionLevel.efficient: return Colors.greenAccent;
      case ConsumptionLevel.moderate: return Colors.orangeAccent;
      case ConsumptionLevel.elevated: return Colors.redAccent;
    }
  }
}
