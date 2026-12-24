import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/redacteur.dart';

class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('redacteurs');

  Stream<QuerySnapshot> get redacteursStream => _collection.snapshots();

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    final redacteur = Redacteur(id: '', nom: nom, specialite: specialite);
    await _collection.add(redacteur.toMap());
  }

  Future<void> modifierRedacteur(
      String id, String nom, String specialite) async {
    final redacteur = Redacteur(id: id, nom: nom, specialite: specialite);
    await _collection.doc(id).update(redacteur.toMap());
  }

  Future<void> supprimerRedacteur(String id) async {
    await _collection.doc(id).delete();
  }
}
