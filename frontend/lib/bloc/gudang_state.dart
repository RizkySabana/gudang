part of 'gudang_bloc.dart';

abstract class GudangState {}

class GudangInitial extends GudangState {}

class GudangLoading extends GudangState {}

class GudangLoaded extends GudangState {
  final List<Gudang> data;
  final String? pesan;
  GudangLoaded(this.data, {this.pesan});
}

class GudangError extends GudangState {
  final String message;
  GudangError(this.message);
}
