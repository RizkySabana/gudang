import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/kategori_bloc.dart';
import '../models/kategori.dart';

class KategoriPage extends StatelessWidget {
  const KategoriPage({super.key});

  // Dialog form untuk tambah (kategori == null) atau ubah
  Future<void> _formDialog(BuildContext context, {Kategori? kategori}) async {
    final bloc = context.read<KategoriBloc>();
    final controller = TextEditingController(
      text: kategori?.namaKategori ?? '',
    );
    final formKey = GlobalKey<FormState>();

    final nama = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(kategori == null ? 'Tambah Kategori' : 'Ubah Kategori'),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Nama Kategori'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, controller.text.trim());
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    if (nama == null) return;

    // Kirim event ke Bloc
    if (kategori == null) {
      bloc.add(KategoriTambah(Kategori(namaKategori: nama)));
    } else {
      bloc.add(KategoriUbah(Kategori(id: kategori.id, namaKategori: nama)));
    }
  }

  // Konfirmasi sebelum menghapus
  Future<void> _hapus(BuildContext context, Kategori kategori) async {
    final bloc = context.read<KategoriBloc>();

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Kategori'),
        content: Text('Hapus "${kategori.namaKategori}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true) bloc.add(KategoriHapus(kategori.id!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kategori')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _formDialog(context),
        child: const Icon(Icons.add),
      ),
      // BlocConsumer = BlocListener (SnackBar) + BlocBuilder (tampilan)
      body: BlocConsumer<KategoriBloc, KategoriState>(
        listener: (context, state) {
          if (state is KategoriLoaded && state.pesan != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.pesan!)));
          }
        },
        builder: (context, state) {
          if (state is KategoriLoading || state is KategoriInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is KategoriError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<KategoriBloc>().add(KategoriLoad()),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final data = (state as KategoriLoaded).data;

          if (data.isEmpty) {
            return const Center(child: Text('Belum ada data'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final kategori = data[index];
              return ListTile(
                title: Text(kategori.namaKategori),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _formDialog(context, kategori: kategori),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _hapus(context, kategori),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
