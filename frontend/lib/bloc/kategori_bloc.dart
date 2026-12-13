import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/kategori.dart';
import '../services/api_service.dart';

part 'kategori_event.dart';
part 'kategori_state.dart';

class KategoriBloc extends Bloc<KategoriEvent, KategoriState> {
  final ApiService _api;

  KategoriBloc(this._api) : super(KategoriInitial()) {
    // READ
    on<KategoriLoad>((event, emit) async {
      emit(KategoriLoading());
      try {
        final data = await _api.getKategoris();
        emit(KategoriLoaded(data));
      } catch (e) {
        emit(KategoriError(_pesan(e)));
      }
    });

    // CREATE
    on<KategoriTambah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.tambahKategori(event.kategori),
        'Data berhasil disimpan',
      );
    });

    // UPDATE
    on<KategoriUbah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.ubahKategori(event.kategori),
        'Data berhasil diubah',
      );
    });

    // DELETE
    on<KategoriHapus>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.hapusKategori(event.id),
        'Data berhasil dihapus',
      );
    });
  }

  // Menjalankan aksi, lalu memuat ulang daftar.
  // Jika gagal, daftar lama tetap tampil dan pesan error dikirim lewat state.
  Future<void> _jalankan(
    Emitter<KategoriState> emit,
    Future<void> Function() aksi,
    String pesanSukses,
  ) async {
    try {
      await aksi();
      final data = await _api.getKategoris();
      emit(KategoriLoaded(data, pesan: pesanSukses));
    } catch (e) {
      final dataLama = state is KategoriLoaded
          ? (state as KategoriLoaded).data
          : <Kategori>[];
      emit(KategoriLoaded(dataLama, pesan: _pesan(e)));
    }
  }

  String _pesan(Object e) => e.toString().replaceFirst('Exception: ', '');
}
