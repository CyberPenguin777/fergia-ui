import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../viewmodels/dashboard_viewmodel.dart';

class AddMeterView extends StatefulWidget {
  const AddMeterView({super.key});

  @override
  State<AddMeterView> createState() => _AddMeterViewState();
}

class _AddMeterViewState extends State<AddMeterView> {
  final TextEditingController _nameController = TextEditingController();
  IconData selectedIcon = Icons.bolt_rounded;
  int selectedMethod = 0; // 0: QR, 1: BLE, 2: Manual

  final List<Map<String, dynamic>> icons = [
    {"icon": Icons.ac_unit_rounded, "label": "A/C"},
    {"icon": Icons.kitchen_rounded, "label": "Refri"},
    {"icon": Icons.lightbulb_rounded, "label": "Luces"},
    {"icon": Icons.tv_rounded, "label": "TV"},
    {"icon": Icons.local_laundry_service_rounded, "label": "Lavado"},
    {"icon": Icons.bolt_rounded, "label": "Otro"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.dashboardGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white),
                  style: IconButton.styleFrom(backgroundColor: Colors.white10),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Vincular",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const Text(
                  "Nuevo medidor",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle("1. Método de vinculación"),
                        const SizedBox(height: 15),
                        _buildMethodSelector(),
                        const SizedBox(height: 30),
                        _sectionTitle("2. Nombre del aparato"),
                        const SizedBox(height: 15),
                        _buildTextField(),
                        const SizedBox(height: 30),
                        _sectionTitle("3. Icono identificador"),
                        const SizedBox(height: 15),
                        _buildIconGrid(),
                        const SizedBox(height: 40),
                        _buildAddButton(context),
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

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white54,
        fontWeight: FontWeight.bold,
        fontSize: 14,
        letterSpacing: 1.1,
      ),
    );
  }

  Widget _buildMethodSelector() {
    return Row(
      children: [
        _methodCard(0, "QR", Icons.qr_code_scanner_rounded),
        const SizedBox(width: 10),
        _methodCard(1, "Bluetooth", Icons.bluetooth_searching_rounded),
        const SizedBox(width: 10),
        _methodCard(2, "Manual", Icons.keyboard_rounded),
      ],
    );
  }

  Widget _methodCard(int index, String label, IconData icon) {
    bool isSelected = selectedMethod == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedMethod = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryGreen : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? AppColors.primaryGreen : Colors.white10,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Colors.black : Colors.white70),
              const SizedBox(height: 10),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.black : Colors.white54,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField() {
    return TextField(
      controller: _nameController,
      style: const TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        hintText: "Ej: Aire principal",
        hintStyle: const TextStyle(color: Colors.white24),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.white10),
        ),
      ),
    );
  }

  Widget _buildIconGrid() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: icons.map((i) {
        bool isSelected = selectedIcon == i['icon'];
        return GestureDetector(
          onTap: () => setState(() => selectedIcon = i['icon']),
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.secondaryBlue : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(i['icon'], color: isSelected ? Colors.black : Colors.white70),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 65,
      child: ElevatedButton(
        onPressed: () {
          if (_nameController.text.isNotEmpty) {
            context.read<DashboardViewModel>().addMeter(
              _nameController.text,
              selectedIcon,
            );
            Navigator.pop(context);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 10,
          shadowColor: AppColors.primaryGreen.withOpacity(0.4),
        ),
        child: const Text(
          "Vincular ahora",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
      ),
    );
  }
}
