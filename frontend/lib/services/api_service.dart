import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/barang.dart';
import '../models/kategori.dart';
import '../models/satuan.dart';
import '../models/supplier.dart';
import '../models/gudang.dart';

class ApiService {
  // Alamat API Laravel (untuk Chrome). Ganti di sini jika pindah ke emulator/HP.
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Header agar Laravel selalu membalas dalam format JSON
  static const Map<String, String> _headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  //  Fungsi bantu umum

  // Mengambil daftar data (GET)
  Future<List<dynamic>> _getList(String path) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$path'),
      headers: _headers,
    );
    _cekResponse(response);
    return jsonDecode(response.body);
  }

  // Menambah data (POST)
  Future<void> _post(String path, Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/$path'),
      headers: _headers,
      body: jsonEncode(data),
    );
    _cekResponse(response);
  }

  // Mengubah data (PUT)
  Future<void> _put(String path, int id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$path/$id'),
      headers: _headers,
      body: jsonEncode(data),
    );
    _cekResponse(response);
  }

  // Menghapus data (DELETE)
  Future<void> _delete(String path, int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$path/$id'),
      headers: _headers,
    );
    _cekResponse(response);
  }

  // Jika status bukan 2xx, muncul error dengan pesan dari Laravel
  void _cekResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      String pesan = 'Terjadi kesalahan (${response.statusCode})';
      try {
        final body = jsonDecode(response.body);
        if (body['message'] != null) pesan = body['message'];
      } catch (_) {}
      throw Exception(pesan);
    }
  }

  // Kategori
  Future<List<Kategori>> getKategoris() async {
    final list = await _getList('kategoris');
    return list.map((e) => Kategori.fromJson(e)).toList();
  }

  Future<void> tambahKategori(Kategori k) => _post('kategoris', k.toJson());
  Future<void> ubahKategori(Kategori k) => _put('kategoris', k.id!, k.toJson());
  Future<void> hapusKategori(int id) => _delete('kategoris', id);

  //  Supplier
  Future<List<Supplier>> getSuppliers() async {
    final list = await _getList('suppliers');
    return list.map((e) => Supplier.fromJson(e)).toList();
  }

  Future<void> tambahSupplier(Supplier s) => _post('suppliers', s.toJson());
  Future<void> ubahSupplier(Supplier s) => _put('suppliers', s.id!, s.toJson());
  Future<void> hapusSupplier(int id) => _delete('suppliers', id);

  //  Satuan
  Future<List<Satuan>> getSatuans() async {
    final list = await _getList('satuans');
    return list.map((e) => Satuan.fromJson(e)).toList();
  }

  Future<void> tambahSatuan(Satuan s) => _post('satuans', s.toJson());
  Future<void> ubahSatuan(Satuan s) => _put('satuans', s.id!, s.toJson());
  Future<void> hapusSatuan(int id) => _delete('satuans', id);

  //  Gudang
  Future<List<Gudang>> getGudangs() async {
    final list = await _getList('gudangs');
    return list.map((e) => Gudang.fromJson(e)).toList();
  }

  Future<void> tambahGudang(Gudang g) => _post('gudangs', g.toJson());
  Future<void> ubahGudang(Gudang g) => _put('gudangs', g.id!, g.toJson());
  Future<void> hapusGudang(int id) => _delete('gudangs', id);

  //  Barang
  Future<List<Barang>> getBarangs() async {
    final list = await _getList('barangs');
    return list.map((e) => Barang.fromJson(e)).toList();
  }

  Future<void> tambahBarang(Barang b) => _post('barangs', b.toJson());
  Future<void> ubahBarang(Barang b) => _put('barangs', b.id!, b.toJson());
  Future<void> hapusBarang(int id) => _delete('barangs', id);
}
