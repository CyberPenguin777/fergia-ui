import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../viewmodels/dashboard_viewmodel.dart';

class StatsOverviewGrid extends StatelessWidget {
  const StatsOverviewGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();
    final data = viewModel.data;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 0.75, // Taller cards to prevent overflow
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _statCard("Semana", data?.weeklyKwh.toStringAsFixed(1) ?? "0.0", AppColors.secondaryBlue, Icons.calendar_view_week_rounded),
        _statCard("Mes", data?.monthlyKwh.toStringAsFixed(1) ?? "0.0", AppColors.primaryGreen, Icons.calendar_month_rounded),
        _statCard("Año", data?.yearlyKwh.toStringAsFixed(0) ?? "0", Colors.purpleAccent, Icons.calendar_today_rounded),
      ],
    );
  }

  Widget _statCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white38,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
