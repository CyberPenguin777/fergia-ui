import '../entities/consumption_entity.dart';

abstract class ConsumptionRepository {
  Stream<ConsumptionEntity> getConsumption();
  Future<void> toggleDevice(String deviceId, bool status);
}
