import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/kategori_bloc.dart';
import '../models/kategori.dart';
import '../app/utils/widget/crud_page_layout.dart';
import '../app/utils/widget/table_gudang.dart';

class KategoriPage extends StatelessWidget {
  const KategoriPage({super.key});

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

    if (kategori == null) {
      bloc.add(KategoriTambah(Kategori(namaKategori: nama)));
    } else {
      bloc.add(KategoriUbah(Kategori(id: kategori.id, namaKategori: nama)));
    }
  }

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
    return BlocConsumer<KategoriBloc, KategoriState>(
      listener: (context, state) {
        if (state is KategoriLoaded && state.pesan != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.pesan!)));
        }
      },
      builder: (context, state) {
        return CrudPageLayout(
          judul: 'Kategori',
          deskripsi: 'Kelola data kategori barang.',
          onTambah: () => _formDialog(context),
          child: _isiTabel(context, state),
        );
      },
    );
  }

  Widget _isiTabel(BuildContext context, KategoriState state) {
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
              onPressed: () => context.read<KategoriBloc>().add(KategoriLoad()),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    final data = (state as KategoriLoaded).data;

    if (data.isEmpty) {
      return const Center(child: Text('Belum ada data kategori.'));
    }

    return TableGudang<Kategori>(
      data: data,
      columns: const [
        DataColumn(label: Text('No.')),
        DataColumn(label: Text('Nama Kategori')),
      ],
      buildCells: (kategori) => [
        DataCell(Text('${data.indexOf(kategori) + 1}')),
        DataCell(Text(kategori.namaKategori)),
      ],
      onEdit: (kategori) => _formDialog(context, kategori: kategori),
      onDelete: (kategori) => _hapus(context, kategori),
    );
  }
}
