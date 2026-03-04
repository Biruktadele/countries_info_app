import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country/core/theme/theme_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Theme Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            BlocBuilder<ThemeCubit, CustomThemeMode>(
              builder: (context, currentMode) {
                return Column(
                  children: [
                    _buildThemeTile(
                      context,
                      title: 'System Default',
                      mode: CustomThemeMode.system,
                      icon: Icons.brightness_auto,
                      isSelected: currentMode == CustomThemeMode.system,
                    ),
                    _buildThemeTile(
                      context,
                      title: 'Light Mode',
                      mode: CustomThemeMode.light,
                      icon: Icons.light_mode,
                      isSelected: currentMode == CustomThemeMode.light,
                    ),
                    _buildThemeTile(
                      context,
                      title: 'Dark Mode',
                      mode: CustomThemeMode.dark,
                      icon: Icons.dark_mode,
                      isSelected: currentMode == CustomThemeMode.dark,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeTile(
    BuildContext context, {
    required String title,
    required CustomThemeMode mode,
    required IconData icon,
    required bool isSelected,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: () {
        context.read<ThemeCubit>().setTheme(mode);
      },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      selected: isSelected,
      selectedTileColor: Colors.blue.withOpacity(0.1),
    );
  }
}
