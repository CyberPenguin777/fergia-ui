import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/consumption_entity.dart';
import '../../viewmodels/dashboard_viewmodel.dart';

class ConsumptionHeader extends StatelessWidget {
  const ConsumptionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();
    final data = viewModel.data;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.4),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          _buildPowerDisplay(data?.currentPower ?? 0.0, viewModel.levelColor),
          const SizedBox(height: 20),
          _buildEnergyBadges(data),
          if (data?.level == ConsumptionLevel.elevated) ...[
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.warning_amber_rounded, color: AppColors.alertRed, size: 20),
                const SizedBox(width: 8),
                const Text(
                  "Alta demanda detectada",
                  style: TextStyle(
                    color: AppColors.alertRed,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildPowerDisplay(double power, Color levelColor) {
    return Column(
      children: [
        Text(
          power.toStringAsFixed(1),
          style: TextStyle(
            color: levelColor,
            fontSize: 72,
            fontWeight: FontWeight.w800,
            letterSpacing: -2,
          ),
        ),
        const Text(
          "Watts",
          style: TextStyle(
            color: Colors.white38,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
      ],
    );
  }

  Widget _buildEnergyBadges(ConsumptionEntity? data) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 12,
      children: [
        _badge(
          Icons.bolt_rounded,
          "${data?.accumulatedKwh.toStringAsFixed(1) ?? '0.0'} kWh",
          AppColors.secondaryBlue,
        ),
        _badge(
          Icons.calendar_today_rounded,
          "Día -15%",
          AppColors.primaryGreen,
        ),
      ],
    );
  }

  Widget _badge(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
