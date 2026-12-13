part of 'satuan_bloc.dart';

abstract class SatuanState {}

class SatuanInitial extends SatuanState {}

class SatuanLoading extends SatuanState {}

class SatuanLoaded extends SatuanState {
  final List<Satuan> data;
  final String? pesan;
  SatuanLoaded(this.data, {this.pesan});
}

class SatuanError extends SatuanState {
  final String message;
  SatuanError(this.message);
}
