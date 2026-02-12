import 'package:cloud_firestore/cloud_firestore.dart';

class GuruService {
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getGuru() {
    return _db
        .collection('teachers')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> addGuru({
    required String name,
    required String email,
    required String nip,
    required String phone,
  }) async {
    await _db.collection('teachers').add({
      'name': name,
      'email': email,
      'nip': nip,
      'phone': phone,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateGuru({
    required String id,
    required String name,
    required String email,
    required String nip,
    required String phone,
  }) async {
    await _db.collection('teachers').doc(id).update({
      'name': name,
      'email': email,
      'nip': nip,
      'phone': phone,
    });
  }

  Future<void> deleteGuru(String id) async {
    await _db.collection('teachers').doc(id).delete();
  }
}
