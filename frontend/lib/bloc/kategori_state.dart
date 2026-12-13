part of 'kategori_bloc.dart';

abstract class KategoriState {}

// Kondisi awal sebelum apa pun dimuat
class KategoriInitial extends KategoriState {}

// Sedang mengambil data
class KategoriLoading extends KategoriState {}

// Data berhasil dimuat. "pesan" berisi hasil aksi terakhir
// (misalnya "Data berhasil disimpan" atau pesan error dari Laravel)
class KategoriLoaded extends KategoriState {
  final List<Kategori> data;
  final String? pesan;
  KategoriLoaded(this.data, {this.pesan});
}

// Gagal memuat data
class KategoriError extends KategoriState {
  final String message;
  KategoriError(this.message);
}
