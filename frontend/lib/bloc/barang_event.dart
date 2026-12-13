part of 'barang_bloc.dart';

abstract class BarangEvent {}

class BarangLoad extends BarangEvent {}

class BarangTambah extends BarangEvent {
  final Barang barang;
  BarangTambah(this.barang);
}

class BarangUbah extends BarangEvent {
  final Barang barang;
  BarangUbah(this.barang);
}

class BarangHapus extends BarangEvent {
  final int id;
  BarangHapus(this.id);
}
