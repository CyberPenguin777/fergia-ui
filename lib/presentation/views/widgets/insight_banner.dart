import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/entities/consumption_entity.dart';
import '../../viewmodels/dashboard_viewmodel.dart';

class InsightBanner extends StatelessWidget {
  const InsightBanner({super.key});

  IconData _statusIcon(ConsumptionLevel? level) {
    switch (level) {
      case ConsumptionLevel.efficient:
        return Icons.check_circle_outline_rounded;
      case ConsumptionLevel.moderate:
        return Icons.info_outline_rounded;
      case ConsumptionLevel.elevated:
        return Icons.warning_amber_rounded;
      default:
        return Icons.analytics_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();
    final data = viewModel.data;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: viewModel.levelColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: viewModel.levelColor.withOpacity(0.2),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: viewModel.levelColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _statusIcon(data?.level),
              color: viewModel.levelColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Recomendación inteligente",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.4,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  data?.insightMessage ?? "Analizando patrones...",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
