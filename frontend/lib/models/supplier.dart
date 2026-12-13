class Supplier {
  final int? id;
  final String namaSupplier;
  final String alamat;
  final String noTelepon;

  Supplier({
    this.id,
    required this.namaSupplier,
    required this.alamat,
    required this.noTelepon,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) {
    return Supplier(
      id: json['id'],
      namaSupplier: json['nama_supplier'],
      alamat: json['alamat'],
      noTelepon: json['no_telepon'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama_supplier': namaSupplier,
      'alamat': alamat,
      'no_telepon': noTelepon,
    };
  }
}
