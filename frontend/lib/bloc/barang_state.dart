part of 'barang_bloc.dart';

abstract class BarangState {}

class BarangInitial extends BarangState {}

class BarangLoading extends BarangState {}

class BarangLoaded extends BarangState {
  final List<Barang> data;
  final String? pesan;
  BarangLoaded(this.data, {this.pesan});
}

class BarangError extends BarangState {
  final String message;
  BarangError(this.message);
}
