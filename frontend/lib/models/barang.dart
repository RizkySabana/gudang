import 'kategori.dart';
import 'satuan.dart';
import 'supplier.dart';
import 'gudang.dart';

class Barang {
  final int? id;
  final String kodeBarang;
  final String namaBarang;
  final int idKategori;
  final int idSupplier;
  final int idSatuan;
  final int idGudang;
  final int stok;
  final int harga;

  // Data relasi, hanya terisi saat dibaca dari API
  final Kategori? kategori;
  final Supplier? supplier;
  final Satuan? satuan;
  final Gudang? gudang;

  Barang({
    this.id,
    required this.kodeBarang,
    required this.namaBarang,
    required this.idKategori,
    required this.idSupplier,
    required this.idSatuan,
    required this.idGudang,
    required this.stok,
    required this.harga,
    this.kategori,
    this.supplier,
    this.satuan,
    this.gudang,
  });

  factory Barang.fromJson(Map<String, dynamic> json) {
    return Barang(
      id: json['id'],
      kodeBarang: json['kode_barang'],
      namaBarang: json['nama_barang'],
      idKategori: json['id_kategori'],
      idSupplier: json['id_supplier'],
      idSatuan: json['id_satuan'],
      idGudang: json['id_gudang'],
      stok: json['stok'],
      // Laravel mengirim decimal sebagai teks ("65000.00"), jadi diubah dulu
      harga: double.parse(json['harga'].toString()).toInt(),
      kategori: json['kategori'] != null
          ? Kategori.fromJson(json['kategori'])
          : null,
      supplier: json['supplier'] != null
          ? Supplier.fromJson(json['supplier'])
          : null,
      satuan: json['satuan'] != null ? Satuan.fromJson(json['satuan']) : null,
      gudang: json['gudang'] != null ? Gudang.fromJson(json['gudang']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kode_barang': kodeBarang,
      'nama_barang': namaBarang,
      'id_kategori': idKategori,
      'id_supplier': idSupplier,
      'id_satuan': idSatuan,
      'id_gudang': idGudang,
      'stok': stok,
      'harga': harga,
    };
  }
}
