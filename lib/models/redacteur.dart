import 'package:cloud_firestore/cloud_firestore.dart';

class Redacteur {
  final String id;
  final String nom;
  final String specialite;

  const Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  // Conversion d'un document Firestore en objet Redacteur
  factory Redacteur.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? {};

    return Redacteur(
      id: document.id,
      nom: data['nom'] as String? ?? '',
      specialite: data['specialite'] as String? ?? '',
    );
  }

  // Conversion de l'objet en Map pour Firestore
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }
}