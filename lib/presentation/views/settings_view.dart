import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../viewmodels/settings_viewmodel.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool pushNotifications = true;
  bool highConsumptionAlerts = true;
  double kwhCost = 3.45; // MXN
  double limitWatts = 850.0;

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
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 30),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildProfileSection(),
                        const SizedBox(height: 30),
                        _buildHAConfigSection(),
                        const SizedBox(height: 30),
                        _buildEnergyConfigSection(),
                        const SizedBox(height: 30),
                        _buildNotificationSection(),
                        const SizedBox(height: 30),
                        _buildHouseInfoSection(),
                        const SizedBox(height: 40),
                        _buildLogoutButton(),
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
          "Preferencias",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        Text(
          "Configuración",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: AppColors.primaryGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.black, size: 35),
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Demo User",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text(
                  "demo@fergia.com",
                  style: TextStyle(color: Colors.white54, fontSize: 14),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined, color: AppColors.secondaryBlue),
          ),
        ],
      ),
    );
  }

  Widget _buildHAConfigSection() {
    final settings = context.watch<SettingsViewModel>();
    return _settingsGroup(
      "Conexión al servidor",
      [
        _settingsTile(
          "IP / URL",
          settings.haUrl,
          Icons.dns_rounded,
          () => _showEditValue("URL", settings.haUrl, (v) => settings.updateConnection(url: v)),
        ),
        _settingsTile(
          "Token de acceso",
          "********",
          Icons.vpn_key_rounded,
          () => _showEditValue("Token", settings.haToken, (v) => settings.updateConnection(token: v)),
        ),
        _switchTile(
          "Modo simulación",
          "Usa datos locales de prueba",
          settings.useMock,
          (v) => settings.updateConnection(mock: v),
        ),
      ],
    );
  }

  Widget _buildEnergyConfigSection() {
    return _settingsGroup(
      "Configuración energética",
      [
        _settingsTile(
          "Costo por kWh (MXN)",
          "\$${kwhCost.toStringAsFixed(2)}",
          Icons.attach_money_rounded,
          () => _showEditValue("Costo kWh", kwhCost.toString(), (v) => setState(() => kwhCost = double.parse(v))),
        ),
        _settingsTile(
          "Límite de alerta (W)",
          "${limitWatts.toInt()} W",
          Icons.speed_rounded,
          () => _showEditValue("Límite de potencia (W)", limitWatts.toString(), (v) => setState(() => limitWatts = double.parse(v))),
        ),
      ],
    );
  }

  Widget _buildNotificationSection() {
    return _settingsGroup(
      "Notificaciones",
      [
        _switchTile(
          "Notificaciones push",
          "Alertas de estado del sistema",
          pushNotifications,
          (v) => setState(() => pushNotifications = v),
        ),
        _switchTile(
          "Alerta de alto consumo",
          "Avisar cuando se supere el límite",
          highConsumptionAlerts,
          (v) => setState(() => highConsumptionAlerts = v),
        ),
      ],
    );
  }

  Widget _buildHouseInfoSection() {
    return _settingsGroup(
      "Mi inmueble",
      [
        _settingsTile("Ubicación", "Valladolid, Yucatán", Icons.location_on_outlined, () {}),
        _settingsTile("Tipo", "Pequeño negocio", Icons.business_outlined, () {}),
      ],
    );
  }

  Widget _settingsGroup(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 10),
          child: Text(
            title,
            style: const TextStyle(color: Colors.white38, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated.withOpacity(0.4),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _settingsTile(String title, String value, IconData icon, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: const TextStyle(color: AppColors.secondaryBlue, fontWeight: FontWeight.bold)),
          const Icon(Icons.chevron_right, color: Colors.white24),
        ],
      ),
    );
  }

  Widget _switchTile(String title, String subtitle, bool value, Function(bool) onChange) {
    return SwitchListTile(
      value: value,
      onChanged: onChange,
      activeColor: AppColors.primaryGreen,
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 12)),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.logout, color: AppColors.alertRed),
        label: const Text("Cerrar sesión", style: TextStyle(color: AppColors.alertRed, fontWeight: FontWeight.bold)),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(20),
          backgroundColor: AppColors.alertRed.withOpacity(0.1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }

  void _showEditValue(String title, String current, Function(String) onSave) {
    final controller = TextEditingController(text: current);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        title: Text("Editar $title", style: const TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            onPressed: () {
              onSave(controller.text);
              Navigator.pop(context);
            },
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }
}
