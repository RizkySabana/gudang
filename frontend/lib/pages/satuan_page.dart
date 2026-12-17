import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/satuan_bloc.dart';
import '../models/satuan.dart';
import '../app/utils/widget/crud_page_layout.dart';
import '../app/utils/widget/table_gudang.dart';

class SatuanPage extends StatelessWidget {
  const SatuanPage({super.key});

  Future<void> _formDialog(BuildContext context, {Satuan? satuan}) async {
    final bloc = context.read<SatuanBloc>();
    final controller = TextEditingController(text: satuan?.namaSatuan ?? '');
    final formKey = GlobalKey<FormState>();

    final nama = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(satuan == null ? 'Tambah Satuan' : 'Ubah Satuan'),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Nama Satuan'),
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

    if (satuan == null) {
      bloc.add(SatuanTambah(Satuan(namaSatuan: nama)));
    } else {
      bloc.add(SatuanUbah(Satuan(id: satuan.id, namaSatuan: nama)));
    }
  }

  Future<void> _hapus(BuildContext context, Satuan satuan) async {
    final bloc = context.read<SatuanBloc>();

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Satuan'),
        content: Text('Hapus "${satuan.namaSatuan}"?'),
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

    if (yakin == true) bloc.add(SatuanHapus(satuan.id!));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SatuanBloc, SatuanState>(
      listener: (context, state) {
        if (state is SatuanLoaded && state.pesan != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.pesan!)));
        }
      },
      builder: (context, state) {
        return CrudPageLayout(
          judul: 'Satuan',
          deskripsi: 'Kelola data satuan barang.',
          onTambah: () => _formDialog(context),
          child: _isiTabel(context, state),
        );
      },
    );
  }

  Widget _isiTabel(BuildContext context, SatuanState state) {
    if (state is SatuanLoading || state is SatuanInitial) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is SatuanError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.read<SatuanBloc>().add(SatuanLoad()),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    final data = (state as SatuanLoaded).data;

    if (data.isEmpty) {
      return const Center(child: Text('Belum ada data satuan.'));
    }

    return TableGudang<Satuan>(
      data: data,
      columns: const [
        DataColumn(label: Text('No.')),
        DataColumn(label: Text('Nama Satuan')),
      ],
      buildCells: (satuan) => [
        DataCell(Text('${data.indexOf(satuan) + 1}')),
        DataCell(Text(satuan.namaSatuan)),
      ],
      onEdit: (satuan) => _formDialog(context, satuan: satuan),
      onDelete: (satuan) => _hapus(context, satuan),
    );
  }
}
