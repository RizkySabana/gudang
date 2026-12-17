import 'package:flutter/material.dart';

import '../style/AppColors.dart';
import 'sidebar.dart';
import 'header.dart';

import '../../../pages/home_page.dart';
import '../../../pages/barang_page.dart';
import '../../../pages/kategori_page.dart';
import '../../../pages/supplier_page.dart';
import '../../../pages/satuan_page.dart';
import '../../../pages/gudang_page.dart';

class CrudPageLayout extends StatelessWidget {
  final String judul;
  final String deskripsi;
  final VoidCallback onTambah;
  final Widget child;

  const CrudPageLayout({
    super.key,
    required this.judul,
    required this.deskripsi,
    required this.onTambah,
    required this.child,
  });

  void _navigasi(BuildContext context, String halaman) {
    Widget? tujuan;

    switch (halaman) {
      case 'Home':
        tujuan = const HomePage();
        break;
      case 'Barang':
        tujuan = const BarangPage();
        break;
      case 'Kategori':
        tujuan = const KategoriPage();
        break;
      case 'Supplier':
        tujuan = const SupplierPage();
        break;
      case 'Satuan':
        tujuan = const SatuanPage();
        break;
      case 'Gudang':
        tujuan = const GudangPage();
        break;
    }

    if (tujuan == null) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => tujuan!),
    );
  }

  @override
  Widget build(BuildContext context) {
    final desktop = MediaQuery.of(context).size.width >= 800;

    return Scaffold(
      backgroundColor: Appcolors.cardBg,
      drawer: desktop
          ? null
          : SideBar(
              halamanAktif: judul,
              onMenuTap: (halaman) {
                Navigator.pop(context);
                _navigasi(context, halaman);
              },
            ),
      body: Row(
        children: [
          if (desktop)
            SizedBox(
              width: 180,
              child: SideBar(
                halamanAktif: judul,
                onMenuTap: (halaman) => _navigasi(context, halaman),
              ),
            ),
          Expanded(
            child: Column(
              children: [
                if (desktop)
                  const Header()
                else
                  SizedBox(
                    height: 80,
                    child: Row(
                      children: [
                        Builder(
                          builder: (context) => IconButton(
                            icon: const Icon(
                              Icons.menu,
                              color: Appcolors.primaryText,
                            ),
                            onPressed: () => Scaffold.of(context).openDrawer(),
                          ),
                        ),
                        const Text(
                          'Aplikasi Gudang',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Appcolors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: EdgeInsets.all(desktop ? 10 : 8),
                    padding: EdgeInsets.all(desktop ? 35 : 18),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          judul,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Appcolors.primaryText,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          deskripsi,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Appcolors.primaryText,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: onTambah,
                            icon: const Icon(Icons.add),
                            label: const Text('Tambah Data'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolors.primaryBg,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Expanded(child: child),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
