import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../services/guru_service.dart';

class GuruListPage extends StatelessWidget {
  const GuruListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GuruService service = GuruService();

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Data Guru',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => const GuruFormDialog(),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Tambah Guru'),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: service.getGuru(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                if (docs.isEmpty) {
                  return const Center(child: Text('Belum ada data guru'));
                }

                return DataTable(
                  columns: const [
                    DataColumn(label: Text('Nama')),
                    DataColumn(label: Text('Email')),
                    DataColumn(label: Text('NIP')),
                    DataColumn(label: Text('Aksi')),
                  ],
                  rows: docs.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;

                    return DataRow(
                      cells: [
                        DataCell(Text(data['name'] ?? '')),
                        DataCell(Text(data['email'] ?? '')),
                        DataCell(Text(data['nip'] ?? '')),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => GuruFormDialog(
                                      id: doc.id,
                                      data: data,
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () async {
                                  await service.deleteGuru(doc.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
class GuruFormDialog extends StatefulWidget {
  final String? id;
  final Map<String, dynamic>? data;

  const GuruFormDialog({super.key, this.id, this.data});

  @override
  State<GuruFormDialog> createState() => _GuruFormDialogState();
}

class _GuruFormDialogState extends State<GuruFormDialog> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final nipCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  final GuruService service = GuruService();

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      nameCtrl.text = widget.data!['name'];
      emailCtrl.text = widget.data!['email'];
      nipCtrl.text = widget.data!['nip'];
      phoneCtrl.text = widget.data!['phone'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.id == null ? 'Tambah Guru' : 'Edit Guru'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Nama')),
          TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: nipCtrl, decoration: const InputDecoration(labelText: 'NIP')),
          TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'No HP')),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (widget.id == null) {
              await service.addGuru(
                name: nameCtrl.text,
                email: emailCtrl.text,
                nip: nipCtrl.text,
                phone: phoneCtrl.text,
              );
            } else {
              await service.updateGuru(
                id: widget.id!,
                name: nameCtrl.text,
                email: emailCtrl.text,
                nip: nipCtrl.text,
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

