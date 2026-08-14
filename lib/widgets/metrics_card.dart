import 'package:flutter/material.dart';
import 'package:gestion_tache/models/tache.dart';
import 'package:gestion_tache/config/espacement.dart';
import 'package:gestion_tache/providers/pourvoiyeur_tache.dart';
import 'package:provider/provider.dart';
import '../config/couleur.dart';
import 'package:girix_code_gauge/girix_code_gauge.dart';

class MetricsCard extends StatefulWidget {
  const MetricsCard({super.key});

  @override
  State<MetricsCard> createState() => _MetricsCardState();
}

class _MetricsCardState extends State<MetricsCard> {
  double efficaciteTache(List<Tache> taches) {
    if (taches.isEmpty) {
      return 0.0;
    }

    int totalTaches = taches.length;
    int completeTaches = taches.where((taches) => taches.estComplete).length;

    double pourcentage = (completeTaches / totalTaches) * 100;
    return pourcentage;
  }

  @override
  Widget build(BuildContext context) {
    final pourvoiyeurTache = context.watch<PourvoiyeurTache>();
    return Card(
      color: couleur.primaireCard,
      child: Padding(
        padding: EdgeInsetsGeometry.all(Espacement.espacementInterne),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Efficacité",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${(efficaciteTache(pourvoiyeurTache.taches))}%",
                  style: TextStyle(fontSize: 50),
                ),
                GxRadialGauge(
                  value: GaugeValue(
                    value: efficaciteTache(
                      pourvoiyeurTache.taches,
                    ),
                  ),
                  size: Size(150, 150),
                ),
              ],
            ),
            const Divider(color: Colors.black, thickness: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Taches en cours: ${pourvoiyeurTache.taches.length}",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  "Taches complétées: ${pourvoiyeurTache.taches.where((tache) => tache.estComplete).length}",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
