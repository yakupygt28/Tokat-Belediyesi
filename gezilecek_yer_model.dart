// lib/models/gezilecek_yer_model.dart

class GezilecekYer {
  final String isim;
  final String aciklama;
  final String konum;
  final String gorsel;

  GezilecekYer({
    required this.isim,
    required this.aciklama,
    required this.konum,
    required this.gorsel,
  });

  // JSON'dan GezilecekYer objesine dönüşüm
  factory GezilecekYer.fromJson(Map<String, dynamic> json) {
    return GezilecekYer(
      isim: json['isim'],
      aciklama: json['aciklama'],
      konum: json['konum'],
      gorsel: json['gorsel'],
    );
  }
}
