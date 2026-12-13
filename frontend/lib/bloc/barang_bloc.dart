import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/barang.dart';
import '../services/api_service.dart';

part 'barang_event.dart';
part 'barang_state.dart';

class BarangBloc extends Bloc<BarangEvent, BarangState> {
  final ApiService _api;

  BarangBloc(this._api) : super(BarangInitial()) {
    on<BarangLoad>((event, emit) async {
      emit(BarangLoading());
      try {
        final data = await _api.getBarangs();
        emit(BarangLoaded(data));
      } catch (e) {
        emit(BarangError(_pesan(e)));
      }
    });

    on<BarangTambah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.tambahBarang(event.barang),
        'Data berhasil disimpan',
      );
    });

    on<BarangUbah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.ubahBarang(event.barang),
        'Data berhasil diubah',
      );
    });

    on<BarangHapus>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.hapusBarang(event.id),
        'Data berhasil dihapus',
      );
    });
  }

  Future<void> _jalankan(
    Emitter<BarangState> emit,
    Future<void> Function() aksi,
    String pesanSukses,
  ) async {
    try {
      await aksi();
      final data = await _api.getBarangs();
      emit(BarangLoaded(data, pesan: pesanSukses));
    } catch (e) {
      final dataLama = state is BarangLoaded
          ? (state as BarangLoaded).data
          : <Barang>[];
      emit(BarangLoaded(dataLama, pesan: _pesan(e)));
    }
  }

  String _pesan(Object e) => e.toString().replaceFirst('Exception: ', '');
}
