import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SiswaAbsenPage extends StatefulWidget {
  const SiswaAbsenPage({super.key});

  @override
  State<SiswaAbsenPage> createState() => _SiswaAbsenPageState();
}

class _SiswaAbsenPageState extends State<SiswaAbsenPage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Absensi Saya')),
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
          final studentId = userData['refId'];

          final dateOnly = DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
          );

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        final picked =
                            await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) {
                          setState(() {
                            selectedDate = picked;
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
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('absensi')
                      .where('studentId',
                          isEqualTo: studentId)
                      .where('date',
                          isEqualTo:
                              Timestamp.fromDate(
                                  dateOnly))
                      .snapshots(),
                  builder: (context, absenSnap) {
                    if (!absenSnap.hasData) {
                      return const Center(
                          child:
                              CircularProgressIndicator());
                    }

                    final docs =
                        absenSnap.data!.docs;

                    if (docs.isEmpty) {
                      return const Center(
                          child: Text(
                              'Belum ada absensi'));
                    }

                    final data =
                        docs.first.data()
                            as Map<String, dynamic>;

                    return Center(
                      child: Text(
                        data['status']
                            .toString()
                            .toUpperCase(),
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold),
                      ),
                    );
                  },
                ),
              )
            ],
          );
        },
      ),
    );
  }
}