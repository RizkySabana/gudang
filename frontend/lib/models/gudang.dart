class Gudang {
  final int? id;
  final String namaGudang;
  final String lokasi;

  Gudang({this.id, required this.namaGudang, required this.lokasi});

  factory Gudang.fromJson(Map<String, dynamic> json) {
    return Gudang(
      id: json['id'],
      namaGudang: json['nama_gudang'],
      lokasi: json['lokasi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'nama_gudang': namaGudang, 'lokasi': lokasi};
  }
}
