import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

DateTime selectedDate = DateTime.now();
bool isSaving = false;
class GuruAbsenPage extends StatefulWidget {
  const GuruAbsenPage({super.key});

  @override
  State<GuruAbsenPage> createState() => _GuruAbsenPageState();
}

class _GuruAbsenPageState extends State<GuruAbsenPage> {
  final Map<String, String> statusMap = {};

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Absensi Hari Ini'),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),
        builder: (context, userSnap) {
          if (!userSnap.hasData ||
              userSnap.data!.data() == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final userData =
              userSnap.data!.data() as Map<String, dynamic>;

          final guruId = userData['refId'];

          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('teachers')
                .doc(guruId)
                .snapshots(),
            builder: (context, guruSnap) {
              if (!guruSnap.hasData ||
                  guruSnap.data!.data() == null) {
                return const Center(
                    child: Text('Data guru tidak ditemukan'));
              }

              final guruData =
                  guruSnap.data!.data() as Map<String, dynamic>;

              final classId = guruData['classId'];

              return StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('students')
                    .where('classId', isEqualTo: classId)
                    .snapshots(),
                builder: (context, siswaSnap) {
                  if (!siswaSnap.hasData) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  final docs = siswaSnap.data!.docs;

                  return Column(
                    children: [
                      Padding(
  padding: const EdgeInsets.all(12),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      ElevatedButton(
        onPressed: () async {
          final picked = await showDatePicker(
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
        child: const Text("Pilih Tanggal"),
      ),
    ],
  ),
),
                      Expanded(
                        child: ListView.builder(
                          itemCount: docs.length,
                          itemBuilder: (context, i) {
                            final siswa =
                                docs[i].data()
                                    as Map<String, dynamic>;
                            final studentId = docs[i].id;

                            return ListTile(
                              title: Text(siswa['name']),
                              trailing: DropdownButton<String>(
                                value: statusMap[studentId],
                                hint: const Text('Status'),
                                items: const [
                                  DropdownMenuItem(
                                      value: 'hadir',
                                      child: Text('Hadir')),
                                  DropdownMenuItem(
                                      value: 'izin',
                                      child: Text('Izin')),
                                  DropdownMenuItem(
                                      value: 'sakit',
                                      child: Text('Sakit')),
                                  DropdownMenuItem(
                                      value: 'alpha',
                                      child: Text('Alpha')),
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    statusMap[studentId] =
                                        value!;
                                  });
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      ElevatedButton(
  onPressed: isSaving
      ? null
      : () async {
          setState(() => isSaving = true);

          final dateOnly = DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
          );

          for (var entry in statusMap.entries) {
            final existing = await FirebaseFirestore.instance
                .collection('absensi')
                .where('studentId', isEqualTo: entry.key)
                .where('date', isEqualTo: Timestamp.fromDate(dateOnly))
                .get();

            if (existing.docs.isEmpty) {
              await FirebaseFirestore.instance
                  .collection('absensi')
                  .add({
                'studentId': entry.key,
                'classId': classId,
                'status': entry.value,
                'date': Timestamp.fromDate(dateOnly),
                'createdBy': uid,
              });
            }
          }

          setState(() => isSaving = false);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Absensi disimpan')),
          );
        },
  child: isSaving
      ? const CircularProgressIndicator(color: Colors.white)
      : const Text("Simpan Absensi"),
),
                    ],
                    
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
