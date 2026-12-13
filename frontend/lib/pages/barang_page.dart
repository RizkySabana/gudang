import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/barang_bloc.dart';
import '../models/barang.dart';
import '../models/kategori.dart';
import '../models/satuan.dart';
import '../models/supplier.dart';
import '../services/api_service.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  // Dialog form untuk tambah (barang == null) atau ubah
  Future<void> _formDialog(BuildContext context, {Barang? barang}) async {
    final bloc = context.read<BarangBloc>();
    final api = ApiService();

    // Ambil pilihan dropdown dari API
    List<Kategori> kategoris;
    List<Supplier> suppliers;
    List<Satuan> satuans;
    try {
      // Tiga request dijalankan bersamaan, bukan satu per satu
      final hasil = await Future.wait([
        api.getKategoris(),
        api.getSuppliers(),
        api.getSatuans(),
      ]);
      kategoris = hasil[0] as List<Kategori>;
      suppliers = hasil[1] as List<Supplier>;
      satuans = hasil[2] as List<Satuan>;
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal memuat data kategori/supplier/satuan'),
        ),
      );
      return;
    }

    if (!context.mounted) return;

    if (kategoris.isEmpty || suppliers.isEmpty || satuans.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi dulu data Kategori, Supplier, dan Satuan'),
        ),
      );
      return;
    }

    final kodeC = TextEditingController(text: barang?.kodeBarang ?? '');
    final namaC = TextEditingController(text: barang?.namaBarang ?? '');
    final stokC = TextEditingController(text: barang?.stok.toString() ?? '');
    final hargaC = TextEditingController(text: barang?.harga.toString() ?? '');
    final formKey = GlobalKey<FormState>();

    int? idKategori = barang?.idKategori;
    int? idSupplier = barang?.idSupplier;
    int? idSatuan = barang?.idSatuan;

    String? wajib(String? v) =>
        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

    String? angka(String? v) {
      if (v == null || v.trim().isEmpty) return 'Wajib diisi';
      if (int.tryParse(v.trim()) == null) return 'Harus berupa angka';
      return null;
    }

    final simpan = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        // StatefulBuilder agar dropdown bisa berubah di dalam dialog
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(barang == null ? 'Tambah Barang' : 'Ubah Barang'),
              content: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: kodeC,
                        decoration: const InputDecoration(
                          labelText: 'Kode Barang',
                        ),
                        validator: wajib,
                      ),
                      TextFormField(
                        controller: namaC,
                        decoration: const InputDecoration(
                          labelText: 'Nama Barang',
                        ),
                        validator: wajib,
                      ),
                      DropdownButtonFormField<int>(
                        initialValue: idKategori,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                        ),
                        items: kategoris
                            .map(
                              (k) => DropdownMenuItem(
                                value: k.id,
                                child: Text(k.namaKategori),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => idKategori = v),
                        validator: (v) => v == null ? 'Pilih kategori' : null,
                      ),
                      DropdownButtonFormField<int>(
                        initialValue: idSupplier,
                        decoration: const InputDecoration(
                          labelText: 'Supplier',
                        ),
                        items: suppliers
                            .map(
                              (s) => DropdownMenuItem(
                                value: s.id,
                                child: Text(s.namaSupplier),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => idSupplier = v),
                        validator: (v) => v == null ? 'Pilih supplier' : null,
                      ),
                      DropdownButtonFormField<int>(
                        initialValue: idSatuan,
                        decoration: const InputDecoration(labelText: 'Satuan'),
                        items: satuans
                            .map(
                              (s) => DropdownMenuItem(
                                value: s.id,
                                child: Text(s.namaSatuan),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => idSatuan = v),
                        validator: (v) => v == null ? 'Pilih satuan' : null,
                      ),
                      TextFormField(
                        controller: stokC,
                        decoration: const InputDecoration(labelText: 'Stok'),
                        keyboardType: TextInputType.number,
                        validator: angka,
                      ),
                      TextFormField(
                        controller: hargaC,
                        decoration: const InputDecoration(labelText: 'Harga'),
                        keyboardType: TextInputType.number,
                        validator: angka,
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
      },
    );

    if (simpan != true) return;

    final data = Barang(
      id: barang?.id,
      kodeBarang: kodeC.text.trim(),
      namaBarang: namaC.text.trim(),
      idKategori: idKategori!,
      idSupplier: idSupplier!,
      idSatuan: idSatuan!,
      stok: int.parse(stokC.text.trim()),
      harga: int.parse(hargaC.text.trim()),
    );

    if (barang == null) {
      bloc.add(BarangTambah(data));
    } else {
      bloc.add(BarangUbah(data));
    }
  }

  Future<void> _hapus(BuildContext context, Barang barang) async {
    final bloc = context.read<BarangBloc>();

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Barang'),
        content: Text('Hapus "${barang.namaBarang}"?'),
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

    if (yakin == true) bloc.add(BarangHapus(barang.id!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Barang')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _formDialog(context),
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<BarangBloc, BarangState>(
        listener: (context, state) {
          if (state is BarangLoaded && state.pesan != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.pesan!)));
          }
        },
        builder: (context, state) {
          if (state is BarangLoading || state is BarangInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BarangError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<BarangBloc>().add(BarangLoad()),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final data = (state as BarangLoaded).data;

          if (data.isEmpty) {
            return const Center(child: Text('Belum ada data'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final barang = data[index];
              return ListTile(
                title: Text('${barang.kodeBarang} - ${barang.namaBarang}'),
                subtitle: Text(
                  'Kategori: ${barang.kategori?.namaKategori ?? '-'}\n'
                  'Supplier: ${barang.supplier?.namaSupplier ?? '-'}\n'
                  'Stok: ${barang.stok} ${barang.satuan?.namaSatuan ?? ''}'
                  '  |  Harga: Rp ${barang.harga}',
                ),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _formDialog(context, barang: barang),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _hapus(context, barang),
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
