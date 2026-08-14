class Tache {
  final String id;
  final String nom;
  final bool estComplete;
  final DateTime dateCreation;
  Tache({
    String? id,
    required this.nom,
    this.estComplete = false,
    DateTime? dateCreation,
  }) : id = DateTime.now().microsecondsSinceEpoch.toString(),
       dateCreation = DateTime.now();

  Tache copyWith({
    String? id,
    String? nom,
    bool? estComplete,
    DateTime? dateCreation,
  }) {
    return Tache(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      estComplete: estComplete ?? this.estComplete,
      dateCreation: dateCreation ?? this.dateCreation,
    );
  }



  
}
