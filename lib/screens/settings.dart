import 'package:flutter/material.dart';
import 'package:gestion_tache/providers/pourvoiyeur_tache.dart';
import 'package:provider/provider.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<PourvoiyeurTache>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres"),
        actions: [

          Switch(
            value: appProvider.isDarkMode,
            onChanged: (bool value) {
              appProvider.toggleTheme(value); // Donne l'ordre au Provider
            },
          ),
        ],
),
      body: const Center(child: Text("Page des paramètres")),
    );
  }
}
