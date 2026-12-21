import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import 'add_meter_view.dart';
import 'widgets/consumption_header.dart';
import 'widgets/insight_banner.dart';
import 'widgets/stats_overview_grid.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.dashboardGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildHeader(),
                  const SizedBox(height: 30),
                  const ConsumptionHeader(),
                  const SizedBox(height: 20),
                  const InsightBanner(),
                  const SizedBox(height: 30),
                  const StatsOverviewGrid(),
                  const SizedBox(height: 30),
                  _buildDeviceQuickControls(context),
                  const SizedBox(height: 30),
                  _buildRecentActivity(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "¡Hola de nuevo!",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            Text(
              "Fergía inicio",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person_outline, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Actividad reciente",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Row(
            children: [
              Icon(Icons.history, color: AppColors.secondaryBlue, size: 28),
              SizedBox(width: 15),
              Expanded(
                child: Text(
                  "Tu consumo fue 15% menor ayer que hoy a las 10:00 AM.",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeviceQuickControls(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();
    final meters = viewModel.meters;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Mis medidores",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton.icon(
              onPressed: () => _goToAddMeter(context),
              icon: const Icon(Icons.add_circle_outline, color: AppColors.primaryGreen),
              label: const Text("Añadir", style: TextStyle(color: AppColors.primaryGreen)),
            ),
          ],
        ),
        const SizedBox(height: 15),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _addDevicePlaceholder(context),
              const SizedBox(width: 15),
              ...List.generate(meters.length, (index) {
                final meter = meters[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 15.0),
                  child: _deviceControlCard(
                    context,
                    index,
                    meter.name,
                    meter.icon,
                    meter.isOn,
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  void _goToAddMeter(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddMeterView()),
    );
  }

  Widget _addDevicePlaceholder(BuildContext context) {
    return InkWell(
      onTap: () => _goToAddMeter(context),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 140,
        height: 150,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.02),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white10,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.qr_code_scanner_rounded, color: AppColors.primaryGreen),
            ),
            const SizedBox(height: 15),
            const Text(
              "Nuevo\nMedidor",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white54,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _deviceControlCard(BuildContext context, int index, String name, IconData icon, bool isOn) {
    return InkWell(
      onTap: () => context.read<DashboardViewModel>().toggleMeter(index),
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 140,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isOn ? AppColors.primaryGreen.withOpacity(0.15) : AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isOn ? AppColors.primaryGreen.withOpacity(0.4) : Colors.white12,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: isOn ? AppColors.primaryGreen : Colors.white38, size: 32),
            const SizedBox(height: 25),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isOn ? Colors.white : Colors.white60,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              isOn ? "Encendido" : "Apagado",
              style: TextStyle(
                color: isOn ? AppColors.primaryGreen : Colors.white24,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
