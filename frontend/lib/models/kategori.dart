class Kategori {
  final int? id;
  final String namaKategori;

  Kategori({this.id, required this.namaKategori});

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: json['id'],
      namaKategori: json['nama_kategori'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'nama_kategori': namaKategori};
  }
}