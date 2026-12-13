import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/kategori_bloc.dart';
import 'bloc/satuan_bloc.dart';
import 'bloc/supplier_bloc.dart';
import 'pages/kategori_page.dart';
import 'pages/satuan_page.dart';
import 'pages/supplier_page.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => KategoriBloc(api)..add(KategoriLoad())),
        BlocProvider(create: (_) => SupplierBloc(api)..add(SupplierLoad())),
        BlocProvider(create: (_) => SatuanBloc(api)..add(SatuanLoad())),
      ],
      child: MaterialApp(
        title: 'Aplikasi Gudang',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        home: const TesTab(),
      ),
    );
  }
}

// Sementara: tiga tab untuk menguji halaman. Akan diganti menu utama.
class TesTab extends StatelessWidget {
  const TesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: const TabBarView(
          children: [KategoriPage(), SupplierPage(), SatuanPage()],
        ),
        bottomNavigationBar: const TabBar(
          tabs: [
            Tab(text: 'Kategori'),
            Tab(text: 'Supplier'),
            Tab(text: 'Satuan'),
          ],
        ),
      ),
    );
  }
}
