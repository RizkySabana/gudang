part of 'gudang_bloc.dart';

abstract class GudangEvent {}

class GudangLoad extends GudangEvent {}

class GudangTambah extends GudangEvent {
  final Gudang gudang;
  GudangTambah(this.gudang);
}

class GudangUbah extends GudangEvent {
  final Gudang gudang;
  GudangUbah(this.gudang);
}

class GudangHapus extends GudangEvent {
  final int id;
  GudangHapus(this.id);
}
