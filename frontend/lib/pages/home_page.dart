import 'package:flutter/material.dart';

import 'barang_page.dart';
import 'kategori_page.dart';
import 'satuan_page.dart';
import 'supplier_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Membuka halaman tujuan
  void _buka(BuildContext context, Widget halaman) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => halaman));
  }

  // Satu kartu menu
  Widget _menu(
    BuildContext context,
    String judul,
    IconData ikon,
    Widget halaman,
  ) {
    return Card(
      child: InkWell(
        onTap: () => _buka(context, halaman),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, size: 48),
            const SizedBox(height: 8),
            Text(judul, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplikasi Gudang')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _menu(context, 'Barang', Icons.inventory_2, const BarangPage()),
            _menu(context, 'Kategori', Icons.category, const KategoriPage()),
            _menu(
              context,
              'Supplier',
              Icons.local_shipping,
              const SupplierPage(),
            ),
            _menu(context, 'Satuan', Icons.straighten, const SatuanPage()),
          ],
        ),
      ),
    );
  }
}
