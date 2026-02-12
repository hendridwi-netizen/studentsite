import 'package:cloud_firestore/cloud_firestore.dart';

class SiswaService {
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getSiswa() {
    return _db
        .collection('students')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> addSiswa({
    required String name,
    required String nis,
    required String email,
    required String gender,
    required String classId,
    required String className,
    required String parentName,
    required String phone,
  }) async {
    await _db.collection('students').add({
      'name': name,
      'nis': nis,
      'email': email,
      'gender': gender,
      'classId': classId,
      'className': className,
      'parentName': parentName,
      'phone': phone,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateSiswa({
    required String id,
    required String name,
    required String nis,
    required String email,
    required String gender,
    required String classId,
    required String className,
    required String parentName,
    required String phone,
  }) async {
    await _db.collection('students').doc(id).update({
      'name': name,
      'nis': nis,
      'email': email,
      'gender': gender,
      'classId': classId,
      'className': className,
      'parentName': parentName,
      'phone': phone,
    });
  }

  Future<void> deleteSiswa(String id) async {
    await _db.collection('students').doc(id).delete();
  }
}
