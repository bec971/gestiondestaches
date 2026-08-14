import 'package:flutter/material.dart';
import 'package:gestion_tache/config/couleur.dart';
import 'package:gestion_tache/config/espacement.dart';
import 'package:gestion_tache/widgets/metrics_card.dart';
import 'package:gestion_tache/widgets/element_tache_card.dart';
import 'package:gestion_tache/providers/pourvoiyeur_tache.dart';
import 'package:provider/provider.dart';
import 'settings.dart';

class ecranTache extends StatefulWidget {
  const ecranTache({super.key});

  @override
  State<ecranTache> createState() => _ecranTacheState();
}

class _ecranTacheState extends State<ecranTache> {
  @override
  Widget build(BuildContext context) {

     
    return SafeArea(
      child: Scaffold(
        backgroundColor: couleur.bacgroundClaire,
        appBar: AppBar(
          backgroundColor: couleur.primaire,
          title: Text(
            "Gestion de tache",
            style: TextStyle(color: couleur.bacgroundClaire),
          ),
          iconTheme: IconThemeData(color: couleur.bacgroundClaire),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Settings()),
                );
              },
              icon: Icon(Icons.settings),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.all(Espacement.espacementExterne),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MetricsCard(),
              SizedBox(height: Espacement.espacementExterne),
              Text(
                "Liste des taches",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: couleur.outlineClaire,
                ),
              ),
              SizedBox(height: Espacement.espacementExterne),

              Expanded(
                child: ListView.builder(
                  itemCount: context.watch<PourvoiyeurTache>().taches.length,
                  itemBuilder: (context, index) {
                    final tache = context
                        .watch<PourvoiyeurTache>()
                        .taches[index];
                    return ElementTacheCard(tache: tache, indexItem: index);
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: couleur.primaireHover,
          onPressed: () {
            final controller = TextEditingController();
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(
                    "Ajouter une nouvelle tâche",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          labelText: "Nom de la tâche",
                          labelStyle: TextStyle(color: couleur.primaire),
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: couleur.primaire,
                            ),
                            onPressed: () {
                              final nom = controller.text.trim().isEmpty
                                  ? 'Nouvelle tâche'
                                  : controller.text.trim();
                              context.read<PourvoiyeurTache>().ajouterTache(
                                nom,
                              );
                              Navigator.pop(context);
                            },
                            child: Text("Ajouter"),
                          ),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: couleur.primaireHover,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Annuler"),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
