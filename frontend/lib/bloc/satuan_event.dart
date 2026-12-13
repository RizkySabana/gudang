part of 'satuan_bloc.dart';

abstract class SatuanEvent {}

class SatuanLoad extends SatuanEvent {}

class SatuanTambah extends SatuanEvent {
  final Satuan satuan;
  SatuanTambah(this.satuan);
}

class SatuanUbah extends SatuanEvent {
  final Satuan satuan;
  SatuanUbah(this.satuan);
}

class SatuanHapus extends SatuanEvent {
  final int id;
  SatuanHapus(this.id);
}
