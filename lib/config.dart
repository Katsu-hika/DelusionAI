import 'dart:io';

import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/repository/theme_notifier.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuta o ThemeNotifier para reconstruir o Switch se o estado mudar
    final themeNotifier = context.watch<ThemeNotifier>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Generation'),
            subtitle: const Text('Configure content generation'),
            onTap: () => locator<GoRouter>().go('/config/presets'),
          ),
          ListTile(
            leading: const Icon(Icons.api),
            title: const Text('API Connection'),
            subtitle: const Text('Manage API keys and endpoints'),
            onTap: () => locator<GoRouter>().go('/config/api'),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Personas'),
            subtitle: const Text('Manage your personas'),
            onTap: () => locator<GoRouter>().go('/config/personas'),
          ),
          ListTile(
            leading: Icon(themeNotifier.isDarkMode(context) ? Icons.dark_mode : Icons.light_mode),
            title: const Text('Dark Mode'),
            subtitle: Text(themeNotifier.isDarkMode(context) ? 'Switch to light theme' : 'Switch to dark theme'),
            onTap: () async{
              final value = !themeNotifier.isDarkMode(context);
              await themeNotifier.saveTheme(value);
              if(!context.mounted) return;
              context.read<ThemeNotifier>().toggleTheme(value);
            }
          ),
          ListTile(
            leading: const Icon(Icons.clear),
            title: const Text("Clear cache"),
            subtitle: const Text("Take out the trash."),
            onTap: () async{
              await _executarLimpezaCache();
            }
          ),
        ],
      ),
    );
  }

  Future<double> obterTamanhoDoCacheEmMB() async {
    try {
      final tempDir = await getTemporaryDirectory();
      int totalBytes = 0;

      if (await tempDir.exists()) {
        final children = tempDir.listSync(recursive: true);
        for (final child in children) {
          if (child is File) {
            totalBytes += await child.length();
          }
        }
      }
      // Converte bytes para MegaBytes (MB)
      return totalBytes / (1024 * 1024);
    } catch (e) {
      return 0.0;
    }
  }

  Future<void> _executarLimpezaCache() async {
    double cacheSize = await obterTamanhoDoCacheEmMB();

    try {
      final tempDir = await getTemporaryDirectory();

      if (await tempDir.exists()) {
        final children = tempDir.listSync(recursive: true);

        for (final child in children) {
          if (child is File) {
            await child.delete();
          }
        }
      }

      SnackbarService.showSnackbar('Removed ${cacheSize.toStringAsFixed(2)} MB of cache');
    } catch (e) {
      SnackbarService.showSnackbar('Error on cleaning cache: $e');
    }
  }
}
