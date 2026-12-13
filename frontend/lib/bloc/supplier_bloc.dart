import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/supplier.dart';
import '../services/api_service.dart';

part 'supplier_event.dart';
part 'supplier_state.dart';

class SupplierBloc extends Bloc<SupplierEvent, SupplierState> {
  final ApiService _api;

  SupplierBloc(this._api) : super(SupplierInitial()) {
    on<SupplierLoad>((event, emit) async {
      emit(SupplierLoading());
      try {
        final data = await _api.getSuppliers();
        emit(SupplierLoaded(data));
      } catch (e) {
        emit(SupplierError(_pesan(e)));
      }
    });

    on<SupplierTambah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.tambahSupplier(event.supplier),
        'Data berhasil disimpan',
      );
    });

    on<SupplierUbah>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.ubahSupplier(event.supplier),
        'Data berhasil diubah',
      );
    });

    on<SupplierHapus>((event, emit) async {
      await _jalankan(
        emit,
        () => _api.hapusSupplier(event.id),
        'Data berhasil dihapus',
      );
    });
  }

  Future<void> _jalankan(
    Emitter<SupplierState> emit,
    Future<void> Function() aksi,
    String pesanSukses,
  ) async {
    try {
      await aksi();
      final data = await _api.getSuppliers();
      emit(SupplierLoaded(data, pesan: pesanSukses));
    } catch (e) {
      final dataLama = state is SupplierLoaded
          ? (state as SupplierLoaded).data
          : <Supplier>[];
      emit(SupplierLoaded(dataLama, pesan: _pesan(e)));
    }
  }

  String _pesan(Object e) => e.toString().replaceFirst('Exception: ', '');
}
