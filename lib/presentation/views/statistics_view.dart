import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import 'widgets/energy_chart.dart';

class StatisticsView extends StatefulWidget {
  const StatisticsView({super.key});

  @override
  State<StatisticsView> createState() => _StatisticsViewState();
}

class _StatisticsViewState extends State<StatisticsView> {
  String selectedFilter = "Hoy";

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();
    final data = viewModel.data;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.dashboardGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 25),
                _buildFilters(),
                const SizedBox(height: 30),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _chartContainer(data?.hourlyHistory),
                        const SizedBox(height: 30),
                        _buildComparisonCards(),
                        const SizedBox(height: 30),
                        _buildPeakInfoCard(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Análisis",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        Text(
          "Estadísticas",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    final filters = ["Hoy", "Semana", "Mes", "Año"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: filters.map((f) => _filterChip(f)).toList(),
    );
  }

  Widget _filterChip(String label) {
    bool isSelected = selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryGreen : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          boxShadow: isSelected
              ? [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.3), blurRadius: 10)]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white70,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _chartContainer(List<double>? history) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.4),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Consumo por hora (W)",
            style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Expanded(child: EnergyChart(history: history ?? [])),
        ],
      ),
    );
  }

  Widget _buildComparisonCards() {
    return Row(
      children: [
        Expanded(child: _miniStatsCard("Ahorro frente a ayer", "-12%", AppColors.primaryGreen, Icons.trending_down_rounded)),
        const SizedBox(width: 15),
        Expanded(child: _miniStatsCard("Costo estimado", "\$145.20", AppColors.secondaryBlue, Icons.payments_outlined)),
      ],
    );
  }

  Widget _miniStatsCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 15),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.white38)),
        ],
      ),
    );
  }

  Widget _buildPeakInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.alertRed.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.alertRed.withOpacity(0.1)),
      ),
      child: const Row(
        children: [
          Icon(Icons.flash_on_rounded, color: AppColors.alertRed),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Pico de consumo", style: TextStyle(color: AppColors.alertRed, fontWeight: FontWeight.bold)),
                Text(
                  "Detectado hoy a las 14:32 (850W). Se recomienda evitar el uso simultáneo de electrodomésticos.",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
