class ConsumptionEntity {
  final double currentPower; // W
  final double accumulatedKwh; // kWh
  final double dailyKwh;
  final double weeklyKwh;
  final double monthlyKwh;
  final double yearlyKwh;
  final ConsumptionLevel level;
  final String insightMessage;
  final List<double> hourlyHistory;

  ConsumptionEntity({
    required this.currentPower,
    required this.accumulatedKwh,
    required this.dailyKwh,
    required this.weeklyKwh,
    required this.monthlyKwh,
    required this.yearlyKwh,
    required this.level,
    required this.insightMessage,
    required this.hourlyHistory,
  });
}

enum ConsumptionLevel {
  efficient,
  moderate,
  elevated,
}
