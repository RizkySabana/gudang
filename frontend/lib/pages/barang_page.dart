import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/utils/widget/crud_page_layout.dart';
import '../app/utils/widget/table_gudang.dart';

import '../bloc/barang_bloc.dart';
import '../models/barang.dart';
import '../models/kategori.dart';
import '../models/satuan.dart';
import '../models/supplier.dart';
import '../models/gudang.dart';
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
    List<Gudang> gudangs;
    try {
      // Tiga request dijalankan bersamaan, bukan satu per satu
      final hasil = await Future.wait([
        api.getKategoris(),
        api.getSuppliers(),
        api.getSatuans(),
        api.getGudangs(),
      ]);
      kategoris = hasil[0] as List<Kategori>;
      suppliers = hasil[1] as List<Supplier>;
      satuans = hasil[2] as List<Satuan>;
      gudangs = hasil[3] as List<Gudang>;
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal memuat data kategori/supplier/satuan/gudang'),
        ),
      );
      return;
    }

    if (!context.mounted) return;

    if (kategoris.isEmpty ||
        suppliers.isEmpty ||
        satuans.isEmpty ||
        gudangs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi dulu data Kategori, Supplier, Satuan dan Gudang'),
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
    int? idGudang = barang?.idGudang;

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
                      DropdownButtonFormField<int>(
                        initialValue: idGudang,
                        decoration: const InputDecoration(labelText: 'Gudang'),
                        items: gudangs
                            .map(
                              (g) => DropdownMenuItem(
                                value: g.id,
                                child: Text(g.namaGudang),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => idGudang = v),
                        validator: (v) => v == null ? 'Pilih gudang' : null,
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
      idGudang: idGudang!,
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
    return BlocConsumer<BarangBloc, BarangState>(
      listener: (context, state) {
        if (state is BarangLoaded && state.pesan != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.pesan!)));
        }
      },
      builder: (context, state) {
        return CrudPageLayout(
          judul: 'Barang',
          deskripsi: 'Kelola data barang yang tersedia di gudang.',
          onTambah: () => _formDialog(context),
          child: _isiTabel(context, state),
        );
      },
    );
  }

  Widget _isiTabel(BuildContext context, BarangState state) {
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
              onPressed: () => context.read<BarangBloc>().add(BarangLoad()),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    final data = (state as BarangLoaded).data;

    if (data.isEmpty) {
      return const Center(child: Text('Belum ada data barang.'));
    }

    return TableGudang<Barang>(
      data: data,
      columns: const [
        DataColumn(label: Text('No.')),
        DataColumn(label: Text('Kode Barang')),
        DataColumn(label: Text('Nama Barang')),
        DataColumn(label: Text('Kategori')),
        DataColumn(label: Text('Supplier')),
        DataColumn(label: Text('Gudang')),
        DataColumn(label: Text('Stok')),
        DataColumn(label: Text('Satuan')),
        DataColumn(label: Text('Harga')),
      ],
      buildCells: (barang) => [
        DataCell(Text('${data.indexOf(barang) + 1}')),
        DataCell(Text(barang.kodeBarang)),
        DataCell(Text(barang.namaBarang)),
        DataCell(Text(barang.kategori?.namaKategori ?? '-')),
        DataCell(Text(barang.supplier?.namaSupplier ?? '-')),
        DataCell(Text(barang.gudang?.namaGudang ?? '-')),
        DataCell(Text('${barang.stok}')),
        DataCell(Text(barang.satuan?.namaSatuan ?? '-')),
        DataCell(Text('Rp ${barang.harga}')),
      ],
      onEdit: (barang) => _formDialog(context, barang: barang),
      onDelete: (barang) => _hapus(context, barang),
    );
  }
}
