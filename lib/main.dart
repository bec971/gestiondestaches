import 'package:flutter/material.dart';
import 'package:gestion_tache/providers/pourvoiyeur_tache.dart';
import 'package:gestion_tache/screens/home_screen.dart';
import 'package:provider/provider.dart';

void main()async
 {
  runApp( ChangeNotifierProvider(
    create: (context) => PourvoiyeurTache(),
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:ecranTache(),
      
    );
  }
}
