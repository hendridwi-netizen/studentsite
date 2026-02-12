import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrangTuaAgendaPage extends StatelessWidget {
  const OrangTuaAgendaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda Anak'),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),
        builder: (context, userSnap) {
          if (!userSnap.hasData || userSnap.data!.data() == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final userData =
              userSnap.data!.data() as Map<String, dynamic>;
          final parentId = userData['refId'];

          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('parents')
                .doc(parentId)
                .snapshots(),
            builder: (context, parentSnap) {
              if (!parentSnap.hasData ||
                  parentSnap.data!.data() == null) {
                return const Center(
                    child: Text('Data orang tua belum tersedia'));
              }

              final parentData =
                  parentSnap.data!.data() as Map<String, dynamic>;

              final dynamic rawChildren = parentData['children'];
              String studentId;

              if (rawChildren is List && rawChildren.isNotEmpty) {
                studentId = rawChildren.first;
              } else if (rawChildren is String) {
                studentId = rawChildren;
              } else {
                return const Center(
                    child: Text('Data anak tidak valid'));
              }

              return StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('students')
                    .doc(studentId)
                    .snapshots(),
                builder: (context, studentSnap) {
                  if (!studentSnap.hasData ||
                      studentSnap.data!.data() == null) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  final siswa =
                      studentSnap.data!.data() as Map<String, dynamic>;

                  final classId = siswa['classId'];

                  return StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('agenda')
                        .where('classId', isEqualTo: classId)
                        .orderBy('date', descending: false)
                        .snapshots(),
                    builder: (context, agendaSnap) {
                      if (!agendaSnap.hasData) {
                        return const Center(
                            child: CircularProgressIndicator());
                      }

                      final docs = agendaSnap.data!.docs;

                      if (docs.isEmpty) {
                        return const Center(
                          child: Text('Belum ada agenda'),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: docs.length,
                        itemBuilder: (context, i) {
                          final data =
                              docs[i].data() as Map<String, dynamic>;

                          final date =
                              (data['date'] as Timestamp).toDate();

                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.event),
                              title: Text(data['title'] ?? '-'),
                              subtitle: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      '${date.day}-${date.month}-${date.year}'),
                                  Text(data['description'] ?? ''),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}