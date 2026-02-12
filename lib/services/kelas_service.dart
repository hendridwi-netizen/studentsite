import 'package:cloud_firestore/cloud_firestore.dart';

class KelasService {
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getKelas() {
    return _db
        .collection('classes')
        .orderBy('level')
        .snapshots();
  }
}
