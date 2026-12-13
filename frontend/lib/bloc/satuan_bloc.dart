import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/satuan.dart';
import '../services/api_service.dart';

part 'satuan_event.dart';
part 'satuan_state.dart';

class SatuanBloc extends Bloc<SatuanEvent, SatuanState> {
  final ApiService _api;

  SatuanBloc(this._api) : super(SatuanInitial()) {
    on<SatuanLoad>((event, emit) async {
      emit(SatuanLoading());
      try {
        final data = await _api.getSatuans();
        emit(SatuanLoaded(data));
      } catch (e) {
        emit(SatuanError(_pesan(e)));
      }
    });

    on<SatuanTambah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.tambahSatuan(event.satuan),
        'Data berhasil disimpan',
      );
    });

    on<SatuanUbah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.ubahSatuan(event.satuan),
        'Data berhasil diubah',
      );
    });

    on<SatuanHapus>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.hapusSatuan(event.id),
        'Data berhasil dihapus',
      );
    });
  }

  Future<void> _jalankan(
    Emitter<SatuanState> emit,
    Future<void> Function() aksi,
    String pesanSukses,
  ) async {
    try {
      await aksi();
      final data = await _api.getSatuans();
      emit(SatuanLoaded(data, pesan: pesanSukses));
    } catch (e) {
      final dataLama = state is SatuanLoaded
          ? (state as SatuanLoaded).data
          : <Satuan>[];
      emit(SatuanLoaded(dataLama, pesan: _pesan(e)));
    }
  }

  String _pesan(Object e) => e.toString().replaceFirst('Exception: ', '');
}
