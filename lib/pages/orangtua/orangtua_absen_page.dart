import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrangTuaAbsenPage extends StatefulWidget {
  const OrangTuaAbsenPage({super.key});

  @override
  State<OrangTuaAbsenPage> createState() =>
      _OrangTuaAbsenPageState();
}

class _OrangTuaAbsenPageState
    extends State<OrangTuaAbsenPage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar:
          AppBar(title: const Text('Absensi Anak')),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),
        builder: (context, userSnap) {
          if (!userSnap.hasData ||
              userSnap.data!.data() == null) {
            return const Center(
                child: CircularProgressIndicator());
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
                    child: Text(
                        'Data orang tua belum ada'));
              }

              final parentData =
                  parentSnap.data!.data()
                      as Map<String, dynamic>;

              final rawChildren =
                  parentData['children'];

              String studentId;

              if (rawChildren is List &&
                  rawChildren.isNotEmpty) {
                studentId = rawChildren.first;
              } else if (rawChildren is String) {
                studentId = rawChildren;
              } else {
                return const Center(
                    child: Text(
                        'Data anak tidak valid'));
              }

              final dateOnly = DateTime(
                selectedDate.year,
                selectedDate.month,
                selectedDate.day,
              );

              return Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        Text(
                          "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
                          style: const TextStyle(
                              fontWeight:
                                  FontWeight.bold),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            final picked =
                                await showDatePicker(
                              context: context,
                              initialDate:
                                  selectedDate,
                              firstDate:
                                  DateTime(2023),
                              lastDate:
                                  DateTime(2030),
                            );
                            if (picked != null) {
                              setState(() {
                                selectedDate =
                                    picked;
                              });
                            }
                          },
                          child: const Text(
                              "Pilih Tanggal"),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child:
                        StreamBuilder<QuerySnapshot>(
                      stream:
                          FirebaseFirestore
                              .instance
                              .collection(
                                  'absensi')
                              .where(
                                  'studentId',
                                  isEqualTo:
                                      studentId)
                              .where(
                                  'date',
                                  isEqualTo:
                                      Timestamp
                                          .fromDate(
                                              dateOnly))
                              .snapshots(),
                      builder:
                          (context, absenSnap) {
                        if (!absenSnap
                            .hasData) {
                          return const Center(
                              child:
                                  CircularProgressIndicator());
                        }

                        final docs =
                            absenSnap
                                .data!.docs;

                        if (docs.isEmpty) {
                          return const Center(
                              child: Text(
                                  'Belum ada absensi'));
                        }

                        final data =
                            docs.first.data()
                                as Map<String,
                                    dynamic>;

                        return Center(
                          child: Text(
                            data['status']
                                .toString()
                                .toUpperCase(),
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight:
                                    FontWeight
                                        .bold),
                          ),
                        );
                      },
                    ),
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}