import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/redacteur.dart';

class RedacteurController {
  final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('redacteurs');

  // Récupération en temps réel
  Stream<List<Redacteur>> getRedacteurs() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs
          .map((document) => Redacteur.fromFirestore(document))
          .toList();
    });
  }

  // Ajouter un rédacteur
  Future<void> ajouterRedacteur({
    required String nom,
    required String specialite,
  }) async {
    await _collection.add({
      'nom': nom.trim(),
      'specialite': specialite.trim(),
      'dateCreation': FieldValue.serverTimestamp(),
    });
  }

  // Modifier un rédacteur
  Future<void> modifierRedacteur({
    required String id,
    required String nom,
    required String specialite,
  }) async {
    await _collection.doc(id).update({
      'nom': nom.trim(),
      'specialite': specialite.trim(),
      'dateModification': FieldValue.serverTimestamp(),
    });
  }

  // Supprimer un rédacteur
  Future<void> supprimerRedacteur(String id) async {
    await _collection.doc(id).delete();
  }
}