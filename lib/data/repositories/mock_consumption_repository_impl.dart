import 'dart:async';
import 'dart:math';
import '../../domain/entities/consumption_entity.dart';
import '../../domain/repositories/consumption_repository.dart';

class MockConsumptionRepositoryImpl implements ConsumptionRepository {
  final _random = Random();
  final _controller = StreamController<ConsumptionEntity>.broadcast();
  
  MockConsumptionRepositoryImpl() {
    _startSimulating();
  }

  void _startSimulating() {
    Timer.periodic(const Duration(seconds: 3), (timer) {
      final power = 150 + _random.nextDouble() * 550; // Random consumption
      final level = _getLevel(power);
      
      final entity = ConsumptionEntity(
        currentPower: power,
        accumulatedKwh: 450.2,
        dailyKwh: 12.5,
        weeklyKwh: 85.3,
        monthlyKwh: 340.1,
        yearlyKwh: 4120.5,
        level: level,
        insightMessage: _getInsight(level),
        hourlyHistory: List.generate(24, (i) => 100 + _random.nextDouble() * 300),
      );
      
      _controller.add(entity);
    });
  }

  ConsumptionLevel _getLevel(double power) {
    if (power < 200) return ConsumptionLevel.efficient;
    if (power < 600) return ConsumptionLevel.moderate;
    return ConsumptionLevel.elevated;
  }

  String _getInsight(ConsumptionLevel level) {
    switch (level) {
      case ConsumptionLevel.efficient:
        return "Consumo eficiente\nNivel óptimo.";
      case ConsumptionLevel.moderate:
        return "Consumo moderado\nSistema operando con normalidad.";
      case ConsumptionLevel.elevated:
        return "Consumo elevado\nApaga luces y equipos en espera.";
    }
  }

  @override
  Stream<ConsumptionEntity> getConsumption() => _controller.stream;

  @override
  Future<void> toggleDevice(String deviceId, bool status) async {
    // Simulated delay for IoT action
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
