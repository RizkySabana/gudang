import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/kategori_bloc.dart';
import 'pages/kategori_page.dart';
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
        // Langsung kirim event KategoriLoad saat aplikasi dibuka
        BlocProvider(create: (_) => KategoriBloc(api)..add(KategoriLoad())),
      ],
      child: MaterialApp(
        title: 'Aplikasi Gudang',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        // Sementara langsung ke Kategori. Nanti diganti menu utama.
        home: const KategoriPage(),
      ),
    );
  }
}
