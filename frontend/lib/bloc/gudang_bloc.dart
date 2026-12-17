import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/gudang.dart';
import '../services/api_service.dart';

part 'gudang_event.dart';
part 'gudang_state.dart';

class GudangBloc extends Bloc<GudangEvent, GudangState> {
  final ApiService _api;

  GudangBloc(this._api) : super(GudangInitial()) {
    on<GudangLoad>((event, emit) async {
      emit(GudangLoading());
      try {
        final data = await _api.getGudangs();
        emit(GudangLoaded(data));
      } catch (e) {
        emit(GudangError(_pesan(e)));
      }
    });

    on<GudangTambah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.tambahGudang(event.gudang),
        'Data berhasil disimpan',
      );
    });

    on<GudangUbah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.ubahGudang(event.gudang),
        'Data berhasil diubah',
      );
    });

    on<GudangHapus>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.hapusGudang(event.id),
        'Data berhasil dihapus',
      );
    });
  }

  Future<void> _jalankan(
    Emitter<GudangState> emit,
    Future<void> Function() aksi,
    String pesanSukses,
  ) async {
    try {
      await aksi();
      final data = await _api.getGudangs();
      emit(GudangLoaded(data, pesan: pesanSukses));
    } catch (e) {
      final dataLama = state is GudangLoaded
          ? (state as GudangLoaded).data
          : <Gudang>[];
      emit(GudangLoaded(dataLama, pesan: _pesan(e)));
    }
  }

  String _pesan(Object e) => e.toString().replaceFirst('Exception: ', '');
}
