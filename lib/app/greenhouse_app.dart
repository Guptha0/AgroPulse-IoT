import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../state/greenhouse_controller.dart';
import '../ui/screens/activity_help_screen.dart';
import '../ui/screens/dashboard_screen.dart';
import '../ui/screens/plant_guide_screen.dart';
import '../ui/screens/settings_screen.dart';
import '../ui/widgets/connection_status_bar.dart';
import 'theme.dart';

/// Root application widget configuring localization (EN/KN/HI/TE), dark theme,
/// Provider state, and 4-tab farmer-friendly navigation shell.
class GreenhouseApp extends StatelessWidget {
  const GreenhouseApp({super.key, this.controller});

  final GreenhouseController? controller;

  @override
  Widget build(BuildContext context) {
    if (controller != null) {
      return ChangeNotifierProvider<GreenhouseController>.value(
        value: controller!,
        child: const _LocalizedMaterialShell(),
      );
    }

    return ChangeNotifierProvider<GreenhouseController>(
      create: (_) => GreenhouseController(),
      child: const _LocalizedMaterialShell(),
    );
  }
}

class _LocalizedMaterialShell extends StatelessWidget {
  const _LocalizedMaterialShell();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GreenhouseController>();

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildAgroLightTheme(),
      darkTheme: buildAgroDarkTheme(),
      themeMode: controller.themeMode,
      locale: controller.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const _MainShell(),
    );
  }
}

class _MainShell extends StatefulWidget {
  const _MainShell();

  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> with WidgetsBindingObserver {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      context.read<GreenhouseController>().handleAppResumed();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = context.watch<GreenhouseController>();
    final tokens = AgroThemeTokens.of(context);

    return Scaffold(
      body: Column(
        children: [
          ConnectionStatusBar(controller: controller),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: const [
                DashboardScreen(),
                PlantGuideScreen(),
                SettingsScreen(),
                ActivityHelpScreen(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: tokens.border, width: 1),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            setState(() => _selectedIndex = index);
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined, size: 26),
              selectedIcon: const Icon(Icons.home_rounded, size: 26),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined, size: 25),
              selectedIcon: const Icon(Icons.menu_book_rounded, size: 25),
              label: l10n.navGuide,
            ),
            NavigationDestination(
              icon: const Icon(Icons.tune_outlined, size: 25),
              selectedIcon: const Icon(Icons.tune_rounded, size: 25),
              label: l10n.navSettings,
            ),
            NavigationDestination(
              icon: const Icon(Icons.fact_check_outlined, size: 25),
              selectedIcon: const Icon(Icons.fact_check_rounded, size: 25),
              label: l10n.navActivityHelp,
            ),
          ],
        ),
      ),
    );
  }
}
