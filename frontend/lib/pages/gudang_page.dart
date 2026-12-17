import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/utils/widget/crud_page_layout.dart';
import '../app/utils/widget/table_gudang.dart';

import '../bloc/gudang_bloc.dart';
import '../models/gudang.dart';

class GudangPage extends StatelessWidget {
  const GudangPage({super.key});

  // Dialog form untuk tambah (gudang == null) atau ubah
  Future<void> _formDialog(BuildContext context, {Gudang? gudang}) async {
    final bloc = context.read<GudangBloc>();
    final namaC = TextEditingController(text: gudang?.namaGudang ?? '');
    final lokasiC = TextEditingController(text: gudang?.lokasi ?? '');
    final formKey = GlobalKey<FormState>();

    String? wajib(String? v) =>
        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

    final simpan = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(gudang == null ? 'Tambah Gudang' : 'Ubah Gudang'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: namaC,
                    decoration: const InputDecoration(labelText: 'Nama Gudang'),
                    validator: wajib,
                  ),
                  TextFormField(
                    controller: lokasiC,
                    decoration: const InputDecoration(labelText: 'Lokasi'),
                    validator: wajib,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    if (simpan != true) return;

    final data = Gudang(
      id: gudang?.id,
      namaGudang: namaC.text.trim(),
      lokasi: lokasiC.text.trim(),
    );

    if (gudang == null) {
      bloc.add(GudangTambah(data));
    } else {
      bloc.add(GudangUbah(data));
    }
  }

  Future<void> _hapus(BuildContext context, Gudang gudang) async {
    final bloc = context.read<GudangBloc>();

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Gudang'),
        content: Text('Hapus "${gudang.namaGudang}"?'),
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

    if (yakin == true) bloc.add(GudangHapus(gudang.id!));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GudangBloc, GudangState>(
      listener: (context, state) {
        if (state is GudangLoaded && state.pesan != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.pesan!)));
        }
      },
      builder: (context, state) {
        return CrudPageLayout(
          judul: 'Gudang',
          deskripsi: 'Kelola data gudang penyimpanan barang.',
          onTambah: () => _formDialog(context),
          child: _isiTabel(context, state),
        );
      },
    );
  }

  Widget _isiTabel(BuildContext context, GudangState state) {
    if (state is GudangLoading || state is GudangInitial) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is GudangError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.read<GudangBloc>().add(GudangLoad()),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    final data = (state as GudangLoaded).data;

    if (data.isEmpty) {
      return const Center(child: Text('Belum ada data gudang.'));
    }

    return TableGudang<Gudang>(
      data: data,
      columns: const [
        DataColumn(label: Text('No.')),
        DataColumn(label: Text('Nama Gudang')),
        DataColumn(label: Text('Lokasi')),
      ],
      buildCells: (gudang) => [
        DataCell(Text('${data.indexOf(gudang) + 1}')),
        DataCell(Text(gudang.namaGudang)),
        DataCell(Text(gudang.lokasi)),
      ],
      onEdit: (gudang) => _formDialog(context, gudang: gudang),
      onDelete: (gudang) => _hapus(context, gudang),
    );
  }
}
