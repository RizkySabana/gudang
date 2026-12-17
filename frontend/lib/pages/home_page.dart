import 'package:flutter/material.dart';

import '../app/utils/style/AppColors.dart';
import '../app/utils/widget/sidebar.dart';
import '../app/utils/widget/header.dart';

import 'barang_page.dart';
import 'kategori_page.dart';
import 'supplier_page.dart';
import 'satuan_page.dart';
import 'gudang_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _buka(BuildContext context, String halaman) {
    Widget? tujuan;

    switch (halaman) {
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

    if (tujuan != null) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => tujuan!));
    }
  }

  Widget _menu(
    BuildContext context,
    String judul,
    String deskripsi,
    IconData ikon,
  ) {
    return InkWell(
      onTap: () => _buka(context, judul),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, size: 45, color: Appcolors.primaryBg),
            const SizedBox(height: 12),
            Text(
              judul,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Appcolors.primaryText,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              deskripsi,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Appcolors.primaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.of(context).size.width;
    final desktop = lebar >= 800;

    return Scaffold(
      backgroundColor: Appcolors.cardBg,
      drawer: desktop
          ? null
          : SideBar(
              halamanAktif: 'Home',
              onMenuTap: (halaman) {
                Navigator.pop(context);
                _buka(context, halaman);
              },
            ),
      body: Row(
        children: [
          if (desktop)
            SizedBox(
              width: 180,
              child: SideBar(
                halamanAktif: 'Home',
                onMenuTap: (halaman) => _buka(context, halaman),
              ),
            ),

          Expanded(
            child: Column(
              children: [
                if (desktop)
                  const Header()
                else
                  Container(
                    height: 80,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Builder(
                          builder: (context) => IconButton(
                            icon: const Icon(
                              Icons.menu,
                              color: Appcolors.primaryText,
                            ),
                            onPressed: () {
                              Scaffold.of(context).openDrawer();
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Aplikasi Gudang',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Appcolors.primaryText,
                              ),
                            ),
                            Text(
                              'Kelola Data Gudang',
                              style: TextStyle(color: Appcolors.primaryText),
                            ),
                          ],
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
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Dashboard',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.primaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Selamat datang di Aplikasi Gudang.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Appcolors.primaryText,
                            ),
                          ),
                          const SizedBox(height: 30),

                          const Text(
                            'Menu Utama',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.primaryText,
                            ),
                          ),
                          const SizedBox(height: 18),

                          GridView.count(
                            crossAxisCount: desktop ? 3 : 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            childAspectRatio: desktop ? 1.2 : 0.9,
                            children: [
                              _menu(
                                context,
                                'Barang',
                                'Kelola data barang',
                                Icons.inventory_2,
                              ),
                              _menu(
                                context,
                                'Kategori',
                                'Kelola kategori barang',
                                Icons.category,
                              ),
                              _menu(
                                context,
                                'Supplier',
                                'Kelola data supplier',
                                Icons.local_shipping,
                              ),
                              _menu(
                                context,
                                'Satuan',
                                'Kelola satuan barang',
                                Icons.straighten,
                              ),
                              _menu(
                                context,
                                'Gudang',
                                'Kelola data gudang',
                                Icons.warehouse,
                              ),
                            ],
                          ),
                        ],
                      ),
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
