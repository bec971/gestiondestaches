import 'package:flutter/material.dart';
import 'package:gestion_tache/models/tache.dart';

class PourvoiyeurTache extends ChangeNotifier {
  final List<Tache> _taches = [];

  List<Tache> get taches => _taches;

  void ajouterTache(String nom) {
    _taches.add(Tache(nom: nom));
    notifyListeners();
  }

  void modifierTache(int index, String nouveauNom) {
    _taches[index] = _taches[index].copyWith(nom: nouveauNom);
    notifyListeners();
  }

  void supprimerTache(int index) {
    _taches.removeAt(index);
    notifyListeners();
  }

  void basculer(int index) {
    _taches[index] = _taches[index].copyWith(
      estComplete: !_taches[index].estComplete,
    );
    notifyListeners();
  }

  
}
