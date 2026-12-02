import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';
import 'models/siswi_model.dart';
import 'widgets/siswi_form_fields.dart';
import 'widgets/siswi_photo_picker.dart';

class SiswiFormScreen extends StatefulWidget {
  const SiswiFormScreen({
    super.key,
    this.initialSiswi,
  });

  final SiswiModel? initialSiswi;

  @override
  State<SiswiFormScreen> createState() => _SiswiFormScreenState();
}

class _SiswiFormScreenState extends State<SiswiFormScreen> {
  late final TextEditingController _namaController;
  late final TextEditingController _nisController;
  late final TextEditingController _kelasController;
  late final TextEditingController _kamarController;

  bool _hasFoto = false;

  bool get _isEditMode => widget.initialSiswi != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialSiswi;
    _namaController = TextEditingController(text: initial?.nama ?? '');
    _nisController = TextEditingController(text: initial?.nis ?? '');
    _kelasController = TextEditingController(text: initial?.kelas ?? '');
    _kamarController = TextEditingController(text: initial?.kamarAsrama ?? '');
    _hasFoto = initial?.isFotoLengkap ?? false;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nisController.dispose();
    _kelasController.dispose();
    _kamarController.dispose();
    super.dispose();
  }

  void _onSubmitPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isEditMode
              ? 'Perubahan data siswi disimpan'
              : 'Siswi baru berhasil ditambahkan',
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 4,
        title: Text(
          _isEditMode ? 'Edit Data Siswi' : 'Tambah Siswi Baru',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 19,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _namaController,
            builder: (context, value, child) => SiswiPhotoPicker(
              nama: value.text,
              hasFoto: _hasFoto,
              onFotoChanged: (val) => setState(() => _hasFoto = val),
            ),
          ),
          const SizedBox(height: 16),
          SiswiFormFields(
            namaController: _namaController,
            nisController: _nisController,
            kelasController: _kelasController,
            kamarController: _kamarController,
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SizedBox(
            height: 54,
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              onPressed: _onSubmitPressed,
              icon: const Icon(Icons.save_rounded, size: 19),
              label: Text(
                _isEditMode ? 'Simpan Perubahan' : 'Tambah Siswi',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}