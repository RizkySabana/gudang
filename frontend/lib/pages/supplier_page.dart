import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/supplier_bloc.dart';
import '../models/supplier.dart';

class SupplierPage extends StatelessWidget {
  const SupplierPage({super.key});

  Future<void> _formDialog(BuildContext context, {Supplier? supplier}) async {
    final bloc = context.read<SupplierBloc>();
    final namaC = TextEditingController(text: supplier?.namaSupplier ?? '');
    final alamatC = TextEditingController(text: supplier?.alamat ?? '');
    final teleponC = TextEditingController(text: supplier?.noTelepon ?? '');
    final formKey = GlobalKey<FormState>();

    String? wajib(String? v) =>
        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

    final simpan = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(supplier == null ? 'Tambah Supplier' : 'Ubah Supplier'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: namaC,
                    decoration: const InputDecoration(
                      labelText: 'Nama Supplier',
                    ),
                    validator: wajib,
                  ),
                  TextFormField(
                    controller: alamatC,
                    decoration: const InputDecoration(labelText: 'Alamat'),
                    validator: wajib,
                  ),
                  TextFormField(
                    controller: teleponC,
                    decoration: const InputDecoration(labelText: 'No. Telepon'),
                    keyboardType: TextInputType.phone,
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

    final data = Supplier(
      id: supplier?.id,
      namaSupplier: namaC.text.trim(),
      alamat: alamatC.text.trim(),
      noTelepon: teleponC.text.trim(),
    );

    if (supplier == null) {
      bloc.add(SupplierTambah(data));
    } else {
      bloc.add(SupplierUbah(data));
    }
  }

  Future<void> _hapus(BuildContext context, Supplier supplier) async {
    final bloc = context.read<SupplierBloc>();

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Supplier'),
        content: Text('Hapus "${supplier.namaSupplier}"?'),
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

    if (yakin == true) bloc.add(SupplierHapus(supplier.id!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supplier')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _formDialog(context),
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<SupplierBloc, SupplierState>(
        listener: (context, state) {
          if (state is SupplierLoaded && state.pesan != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.pesan!)));
          }
        },
        builder: (context, state) {
          if (state is SupplierLoading || state is SupplierInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SupplierError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<SupplierBloc>().add(SupplierLoad()),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final data = (state as SupplierLoaded).data;

          if (data.isEmpty) {
            return const Center(child: Text('Belum ada data'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final supplier = data[index];
              return ListTile(
                title: Text(supplier.namaSupplier),
                subtitle: Text('${supplier.alamat}\n${supplier.noTelepon}'),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _formDialog(context, supplier: supplier),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _hapus(context, supplier),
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
