import 'package:flutter/material.dart';
import 'package:gestion_tache/config/couleur.dart';
import 'package:gestion_tache/config/espacement.dart';
import 'package:gestion_tache/providers/pourvoiyeur_tache.dart';
import 'package:provider/provider.dart';
import 'package:gestion_tache/models/tache.dart';

class ElementTacheCard extends StatefulWidget {
  final Tache tache;
  final int indexItem;

  const ElementTacheCard({
    super.key,
    required this.tache,
    required this.indexItem,
  });

  @override
  State<ElementTacheCard> createState() => _ElementTacheCardState();
}

class _ElementTacheCardState extends State<ElementTacheCard> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController texteController = TextEditingController(
      text: widget.tache.nom,
    );
    return Card(
      color: couleur.primaireCard,
      child: Padding(
        padding: EdgeInsets.all(Espacement.espacementInterne),
        child: SizedBox(
          height: 90,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              VerticalDivider(color: couleur.outlineClaire, thickness: 2),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, //
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: couleur.primaire,
                          ), // Placé correctement à la racine de l'IconButton
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text("Modifier la tâche"),
                                  content: TextField(
                                    controller: texteController,
                                    decoration: const InputDecoration(
                                      labelText: "Nouveau nom de la tâche",
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Annuler"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        context
                                            .read<PourvoiyeurTache>()
                                            .modifierTache(
                                              widget.indexItem,
                                              texteController.text.trim(),
                                            );
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Modifier"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),

                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text("Supprimer la tâche"),
                                  content: const Text(
                                    "Êtes-vous sûr de vouloir supprimer cette tâche ?",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Annuler"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        context
                                            .read<PourvoiyeurTache>()
                                            .supprimerTache(widget.indexItem);
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Supprimer"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: const Icon(
                            Icons.delete,
                            color: couleur.primaireHover,
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        widget.tache.nom,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: couleur.bacgroundSombre,
                          decoration: widget.tache.estComplete
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          widget.tache.dateCreation
                              .toLocal()
                              .toString()
                              .split(' ')
                              .first,
                          style: TextStyle(
                            fontSize: 12,
                            color: couleur.outlineClaire,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
