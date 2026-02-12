import 'package:flutter/material.dart';
import '../../../services/account_service.dart';

class GenerateAccountDialog extends StatefulWidget {
  const GenerateAccountDialog({super.key});

  @override
  State<GenerateAccountDialog> createState() => _GenerateAccountDialogState();
}

class _GenerateAccountDialogState extends State<GenerateAccountDialog> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController studentNameController =
      TextEditingController();
  final TextEditingController studentEmailController =
      TextEditingController();
  final TextEditingController studentPasswordController =
      TextEditingController();

  final TextEditingController parentNameController =
      TextEditingController();
  final TextEditingController parentEmailController =
      TextEditingController();

  bool isLoading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      await AccountService().createStudentWithParent(
        studentName: studentNameController.text.trim(),
        studentEmail: studentEmailController.text.trim(),
        studentPassword: studentPasswordController.text.trim(),
        parentName: parentNameController.text.trim(),
        parentEmail: parentEmailController.text.trim(),
      );

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Akun siswa & orang tua berhasil dibuat')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuat akun: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Generate Akun Siswa & Orang Tua'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // SISWA
              TextFormField(
                controller: studentNameController,
                decoration: const InputDecoration(labelText: 'Nama Siswa'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: studentEmailController,
                decoration: const InputDecoration(labelText: 'Email Siswa'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: studentPasswordController,
                decoration: const InputDecoration(labelText: 'Password Siswa'),
                obscureText: true,
                validator: (v) =>
                    v == null || v.length < 6 ? 'Minimal 6 karakter' : null,
              ),

              const Divider(height: 32),

              // ORANG TUA
              TextFormField(
                controller: parentNameController,
                decoration: const InputDecoration(labelText: 'Nama Orang Tua'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: parentEmailController,
                decoration: const InputDecoration(labelText: 'Email Orang Tua'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Wajib diisi' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isLoading ? null : () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: isLoading ? null : _submit,
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Generate'),
        ),
      ],
    );
  }
}
