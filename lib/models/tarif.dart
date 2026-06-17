class Tarif {
  int? id;
  String ad;
  String kategori;
  String malzemeler;
  String yapilis;
  String? fotografYolu;
  bool favori;
  int hazirlamaSuresi; // dakika
  DateTime olusturmaTarihi;

  Tarif({
    this.id,
    required this.ad,
    required this.kategori,
    required this.malzemeler,
    required this.yapilis,
    this.fotografYolu,
    this.favori = false,
    this.hazirlamaSuresi = 0,
    DateTime? olusturmaTarihi,
  }) : olusturmaTarihi = olusturmaTarihi ?? DateTime.now();

  // SQLite'a kaydetmek için Map'e çevir
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ad': ad,
      'kategori': kategori,
      'malzemeler': malzemeler,
      'yapilis': yapilis,
      'fotografYolu': fotografYolu,
      'favori': favori ? 1 : 0,
      'hazirlamaSuresi': hazirlamaSuresi,
      'olusturmaTarihi': olusturmaTarihi.toIso8601String(),
    };
  }

  // SQLite'tan gelen Map'i Tarif nesnesine çevir
  factory Tarif.fromMap(Map<String, dynamic> map) {
    return Tarif(
      id: map['id'],
      ad: map['ad'],
      kategori: map['kategori'],
      malzemeler: map['malzemeler'],
      yapilis: map['yapilis'],
      fotografYolu: map['fotografYolu'],
      favori: map['favori'] == 1,
      hazirlamaSuresi: map['hazirlamaSuresi'] ?? 0,
      olusturmaTarihi: DateTime.parse(map['olusturmaTarihi']),
    );
  }
}
