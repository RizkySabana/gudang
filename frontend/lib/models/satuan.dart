class Satuan {
  final int? id;
  final String namaSatuan;

  Satuan({this.id, required this.namaSatuan});

  factory Satuan.fromJson(Map<String, dynamic> json) {
    return Satuan(id: json['id'], namaSatuan: json['nama_satuan']);
  }

  Map<String, dynamic> toJson() {
    return {'nama_satuan': namaSatuan};
  }
}
