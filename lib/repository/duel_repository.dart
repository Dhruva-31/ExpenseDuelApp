import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_duel_app/models/duel_model.dart';

class DuelRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createDuel(DuelModel duel) async {
    try {
      final docRef = _firestore.collection('duels').doc();
      duel.id = docRef.id;

      await docRef.set(duel.toMap());
    } catch (e) {
      throw Exception("Failed to create duel: $e");
    }
  }

  Stream<List<DuelModel>> getUserDuels(String userName) {
    return _firestore
        .collection('duels')
        .where('participant1', isEqualTo: userName)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => DuelModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }
}
