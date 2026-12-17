import 'package:flutter/material.dart';

import '../style/AppColors.dart';

class SideBar extends StatelessWidget {
  final String halamanAktif;
  final Function(String) onMenuTap;

  const SideBar({
    super.key,
    required this.halamanAktif,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0,
      child: Container(
        color: Appcolors.primaryBg,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Logo
              Container(
                height: 100,
                padding: const EdgeInsets.only(top: 30),
                width: double.infinity,
                alignment: Alignment.topCenter,
                child: const Icon(
                  Icons.warehouse,
                  size: 45,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 50),

              _menu('Home', Icons.home, Icons.home_outlined),
              _menu('Barang', Icons.inventory_2, Icons.inventory_2_outlined),
              _menu('Kategori', Icons.category, Icons.category_outlined),
              _menu(
                'Supplier',
                Icons.local_shipping,
                Icons.local_shipping_outlined,
              ),
              _menu('Satuan', Icons.straighten, Icons.straighten),
              _menu('Gudang', Icons.warehouse, Icons.warehouse_outlined),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menu(String nama, IconData ikonAktif, IconData ikonTidakAktif) {
    final aktif = halamanAktif == nama;

    return SizedBox(
      height: 100,
      child: Center(
        child: InkWell(
          onTap: () => onMenuTap(nama),
          child: Column(
            children: [
              Container(
                height: 40,
                width: 100,
                decoration: aktif
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Colors.orange[50],
                      )
                    : const BoxDecoration(),
                child: Icon(
                  aktif ? ikonAktif : ikonTidakAktif,
                  color: Appcolors.primaryText,
                  size: 30,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                nama,
                style: TextStyle(color: Appcolors.primaryText, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
