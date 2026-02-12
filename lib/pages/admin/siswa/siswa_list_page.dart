import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../services/siswa_service.dart';
import '../../../services/kelas_service.dart';
import 'generate_account_dialog.dart';

class SiswaListPage extends StatelessWidget {
  const SiswaListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SiswaService siswaService = SiswaService();

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= HEADER =================
          Row(
            children: [
              const Text(
                'Data Siswa',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Tambah Siswa'),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => const SiswaFormDialog(),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ================= TABLE =================
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: siswaService.getSiswa(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                if (docs.isEmpty) {
                  return const Center(child: Text('Belum ada data siswa'));
                }

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Nama')),
                      DataColumn(label: Text('NIS')),
                      DataColumn(label: Text('Kelas')),
                      DataColumn(label: Text('Aksi')),
                    ],
                    rows: docs.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;

                      return DataRow(
                        cells: [
                          DataCell(Text(data['name'] ?? '')),
                          DataCell(Text(data['nis'] ?? '')),
                          DataCell(Text(data['className'] ?? '')),
                          DataCell(
                            Row(
                              children: [
                                // ===== GENERATE AKUN =====
                                IconButton(
                                  icon: const Icon(Icons.key, color: Colors.orange),
                                  tooltip: 'Generate Akun',
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => const GenerateAccountDialog(
                                        
                                      ),
                                    );
                                  },
                                ),

                                // ===== EDIT =====
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => SiswaFormDialog(
                                        id: doc.id,
                                        data: data,
                                      ),
                                    );
                                  },
                                ),

                                // ===== DELETE =====
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () async {
                                    await siswaService.deleteSiswa(doc.id);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// =======================================================================
// ======================= FORM TAMBAH / EDIT SISWA =======================
// =======================================================================

class SiswaFormDialog extends StatefulWidget {
  final String? id;
  final Map<String, dynamic>? data;

  const SiswaFormDialog({super.key, this.id, this.data});

  @override
  State<SiswaFormDialog> createState() => _SiswaFormDialogState();
}

class _SiswaFormDialogState extends State<SiswaFormDialog> {
  final nameCtrl = TextEditingController();
  final nisCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final parentCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  String gender = 'L';

  String? classId;
  String? className;

  final SiswaService siswaService = SiswaService();
  final KelasService kelasService = KelasService();

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      nameCtrl.text = widget.data!['name'];
      nisCtrl.text = widget.data!['nis'];
      emailCtrl.text = widget.data!['email'];
      parentCtrl.text = widget.data!['parentName'];
      phoneCtrl.text = widget.data!['phone'];
      gender = widget.data!['gender'];
      classId = widget.data!['classId'];
      className = widget.data!['className'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.id == null ? 'Tambah Siswa' : 'Edit Siswa'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: nisCtrl,
              decoration: const InputDecoration(labelText: 'NIS'),
            ),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: gender,
              decoration: const InputDecoration(labelText: 'Jenis Kelamin'),
              items: const [
                DropdownMenuItem(value: 'L', child: Text('Laki-laki')),
                DropdownMenuItem(value: 'P', child: Text('Perempuan')),
              ],
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),

            const SizedBox(height: 8),

            // ================= DROPDOWN KELAS DINAMIS =================
            StreamBuilder<QuerySnapshot>(
              stream: kelasService.getKelas(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.all(8),
                    child: CircularProgressIndicator(),
                  );
                }

                final kelasDocs = snapshot.data!.docs;

                return DropdownButtonFormField<String>(
                  value: classId,
                  hint: const Text('Pilih Kelas'),
                  decoration: const InputDecoration(labelText: 'Kelas'),
                  items: kelasDocs.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return DropdownMenuItem<String>(
                      value: doc.id,
                      child: Text(data['name']),
                    );
                  }).toList(),
                  onChanged: (value) {
                    final selected =
                        kelasDocs.firstWhere((d) => d.id == value);
                    final data =
                        selected.data() as Map<String, dynamic>;

                    setState(() {
                      classId = value;
                      className = data['name'];
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 8),

            TextField(
              controller: parentCtrl,
              decoration: const InputDecoration(labelText: 'Nama Orang Tua'),
            ),
            TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'No HP'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (classId == null || className == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Kelas wajib dipilih')),
              );
              return;
            }

            if (widget.id == null) {
              await siswaService.addSiswa(
                name: nameCtrl.text,
                nis: nisCtrl.text,
                email: emailCtrl.text,
                gender: gender,
                classId: classId!,
                className: className!,
                parentName: parentCtrl.text,
                phone: phoneCtrl.text,
              );
            } else {
              await siswaService.updateSiswa(
                id: widget.id!,
                name: nameCtrl.text,
                nis: nisCtrl.text,
                email: emailCtrl.text,
                gender: gender,
                classId: classId!,
                className: className!,
                parentName: parentCtrl.text,
                phone: phoneCtrl.text,
              );
            }

            Navigator.pop(context);
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
