import 'package:cloud_firestore/cloud_firestore.dart';

class AgendaService {
  final _db = FirebaseFirestore.instance;

  Future<void> addAgenda({
    required DateTime date,
    required String title,
    required String note,
  }) async {
    await _db.collection('agenda').add({
      'date': DateTime(date.year, date.month, date.day),
      'title': title,
      'note': note,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getAgendaByDate(DateTime date) {
    final selected = DateTime(date.year, date.month, date.day);

    return _db
        .collection('agenda')
        .where('date', isEqualTo: selected)
        .snapshots();
  }
}
