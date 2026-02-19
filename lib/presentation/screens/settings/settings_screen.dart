import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/providers/theme_provider.dart';
import 'package:provider/provider.dart';

/// App settings — demonstrates Provider consumption and the new RadioGroup API.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          // ── Appearance ─────────────────────────────────────────────────
          const _SectionHeader('Appearance'),
          SwitchListTile(
            secondary: const Icon(Icons.brightness_6),
            title: const Text('Dark Mode'),
            subtitle: Text(themeProvider.isDark ? 'On' : 'Off'),
            value: themeProvider.isDark,
            onChanged: (_) => themeProvider.toggleTheme(),
          ),
          const Divider(indent: 16, endIndent: 16),

          // RadioGroup replaces the deprecated groupValue / onChanged pattern
          // on RadioListTile (deprecated since Flutter 3.32).
          RadioGroup<ThemeMode>(
            groupValue: themeProvider.themeMode,
            onChanged: (v) {
              if (v != null) themeProvider.setThemeMode(v);
            },
            child: const Column(
              children: [
                RadioListTile<ThemeMode>(
                  secondary: Icon(Icons.phone_android),
                  title: Text('System Default'),
                  subtitle: Text('Follows device setting'),
                  value: ThemeMode.system,
                ),
                RadioListTile<ThemeMode>(
                  secondary: Icon(Icons.light_mode),
                  title: Text('Light Theme'),
                  value: ThemeMode.light,
                ),
                RadioListTile<ThemeMode>(
                  secondary: Icon(Icons.dark_mode),
                  title: Text('Dark Theme'),
                  value: ThemeMode.dark,
                ),
              ],
            ),
          ),

          // ── About ──────────────────────────────────────────────────────
          const Divider(),
          const _SectionHeader('About'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('App Version'),
            trailing: Text(
              '1.0.0',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('Framework'),
            trailing: Text(
              'Flutter + Dart',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.architecture),
            title: const Text('Architecture'),
            trailing: Text(
              'Clean + Provider',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
