part of 'kategori_bloc.dart';

abstract class KategoriEvent {}

// Ambil semua kategori
class KategoriLoad extends KategoriEvent {}

// Tambah kategori
class KategoriTambah extends KategoriEvent {
  final Kategori kategori;
  KategoriTambah(this.kategori);
}

// Ubah kategori
class KategoriUbah extends KategoriEvent {
  final Kategori kategori;
  KategoriUbah(this.kategori);
}

// Hapus kategori
class KategoriHapus extends KategoriEvent {
  final int id;
  KategoriHapus(this.id);
}
