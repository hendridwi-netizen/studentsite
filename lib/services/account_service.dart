import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Membuat akun siswa (Auth) + data siswa (Firestore)
  /// + data orang tua (Firestore, BELUM AKTIF)
  Future<void> createStudentWithParent({
    required String studentEmail,
    required String studentPassword,
    required String studentName,
    required String parentName,
    required String parentEmail,
  }) async {
    try {
      // 1️⃣ CREATE AUTH SISWA
      UserCredential studentCredential =
          await _auth.createUserWithEmailAndPassword(
        email: studentEmail,
        password: studentPassword,
      );

      final String studentUid = studentCredential.user!.uid;

      // 2️⃣ SIMPAN DATA SISWA
      await _firestore.collection('students').doc(studentUid).set({
        'name': studentName,
        'email': studentEmail,
        'parentEmail': parentEmail,
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'aktif',
      });

      // 3️⃣ SIMPAN DATA ORANG TUA (BELUM ADA AUTH)
      await _firestore.collection('parents').add({
        'name': parentName,
        'email': parentEmail,
        'children': [studentUid], // UID SISWA (STRING)
        'status': 'belum_aktif',
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      rethrow;
    }
  }
}