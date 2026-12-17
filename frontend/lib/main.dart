import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/barang_bloc.dart';
import 'bloc/kategori_bloc.dart';
import 'bloc/satuan_bloc.dart';
import 'bloc/supplier_bloc.dart';
import 'bloc/gudang_bloc.dart';
import 'pages/home_page.dart';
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
        BlocProvider(create: (_) => BarangBloc(api)..add(BarangLoad())),
        BlocProvider(create: (_) => GudangBloc(api)..add(GudangLoad())),
      ],
      child: MaterialApp(
        title: 'Aplikasi Gudang',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        home: const HomePage(),
      ),
    );
  }
}
