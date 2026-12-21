import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/mock_consumption_repository_impl.dart';
import 'domain/repositories/consumption_repository.dart';
import 'presentation/viewmodels/settings_viewmodel.dart';
import 'presentation/viewmodels/dashboard_viewmodel.dart';
import 'presentation/views/login_view.dart';
import 'presentation/views/main_scaffold.dart';

void main() {
  runApp(const FergiaApp());
}

class FergiaApp extends StatelessWidget {
  const FergiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsViewModel()),
        // Repository Injection
        Provider<ConsumptionRepository>(
          create: (_) => MockConsumptionRepositoryImpl(),
        ),
        // ViewModel Injection
        ChangeNotifierProxyProvider<ConsumptionRepository, DashboardViewModel>(
          create: (context) => DashboardViewModel(
            context.read<ConsumptionRepository>(),
          ),
          update: (context, repo, dashboard) {
             // Logic to re-init if repo changes in future sessions
             return dashboard ?? DashboardViewModel(repo);
          },
        ),
      ],
      child: MaterialApp(
        title: 'FERGÍA',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const LoginView(),
      ),
    );
  }
}
