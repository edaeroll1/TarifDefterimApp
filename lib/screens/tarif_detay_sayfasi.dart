import 'dart:io';
import 'package:flutter/material.dart';
import '../models/tarif.dart';
import '../database/veritabani_yoneticisi.dart';
import 'tarif_ekle_duzenle_sayfasi.dart';

class TarifDetaySayfasi extends StatefulWidget {
  final Tarif tarif;

  const TarifDetaySayfasi({super.key, required this.tarif});

  @override
  State<TarifDetaySayfasi> createState() => _TarifDetaySayfasiState();
}

class _TarifDetaySayfasiState extends State<TarifDetaySayfasi> {
  final VeritabaniYoneticisi _db = VeritabaniYoneticisi();
  late Tarif _tarif;

  @override
  void initState() {
    super.initState();
    _tarif = widget.tarif;
  }

  Future<void> _favoriDegistir() async {
    try {
      await _db.favoriDegistir(_tarif.id!, !_tarif.favori);
      setState(() => _tarif.favori = !_tarif.favori);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hata oluştu')),
      );
    }
  }

  // Kategori için emoji döndür
  String _kategoriEmoji(String kategori) {
    switch (kategori) {
      case 'Kahvaltı': return '🍳';
      case 'Öğle Yemeği': return '🥗';
      case 'Akşam Yemeği': return '🍽️';
      case 'Tatlı': return '🍰';
      case 'Atıştırmalık': return '🍿';
      case 'İçecek': return '🥤';
      case 'Diyet': return '🥑';
      default: return '🍴';
    }
  }

  @override
  Widget build(BuildContext context) {
    final textColor = const Color(0xFF4A362E);
    final greenColor = const Color(0xFF5B6E36);
    final goldColor = const Color(0xFFD0B888);
    final bgColor = const Color(0xFFFAF7F0);

    final malzemeler = _tarif.malzemeler.split('\n')
        .where((m) => m.trim().isNotEmpty).toList();

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          // Üst fotoğraf alanı
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: bgColor,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: bgColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.arrow_back, color: textColor),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: bgColor.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _tarif.favori ? Icons.favorite : Icons.favorite_border,
                    color: _tarif.favori ? Colors.red.shade400 : textColor,
                  ),
                ),
                onPressed: _favoriDegistir,
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: bgColor.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.edit, color: textColor),
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          TarifEkleDuzenleSayfasi(tarifDuzenle: _tarif),
                    ),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _tarif.fotografYolu != null &&
                      File(_tarif.fotografYolu!).existsSync()
                  ? Image.file(
                      File(_tarif.fotografYolu!),
                      fit: BoxFit.cover,
                    )
                  : Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.grey.shade100, Colors.grey.shade200],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _kategoriEmoji(_tarif.kategori),
                          style: const TextStyle(fontSize: 80),
                        ),
                      ),
                    ),
            ),
          ),

          // İçerik
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tarif adı ve kategori
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _tarif.ad,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Etiketler
                  Wrap(
                    spacing: 8,
                    children: [
                      _etiket(
                          _tarif.kategori,
                          greenColor),
                      if (_tarif.hazirlamaSuresi > 0)
                        _etiket('${_tarif.hazirlamaSuresi} dk',
                            greenColor),
                      if (_tarif.favori)
                        _etiket('Favori', greenColor),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Malzemeler bölümü
                  _bolumBasligi('Malzemeler', greenColor),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: goldColor),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: malzemeler.asMap().entries.map((entry) {
                        final isLast = entry.key == malzemeler.length - 1;
                        return Column(
                          children: [
                            ListTile(
                              leading: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text('•',
                                      style: TextStyle(
                                          color: greenColor,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              title: Text(
                                entry.value.trim(),
                                style: TextStyle(fontSize: 15, color: textColor),
                              ),
                            ),
                            if (!isLast)
                              Divider(
                                  height: 1,
                                  color: Colors.black.withOpacity(0.05),
                                  indent: 16,
                                  endIndent: 16),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Yapılış bölümü
                  _bolumBasligi('Yapılışı', greenColor),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: goldColor),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      _tarif.yapilis,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.7,
                        color: textColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _etiket(String metin, Color renk) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: renk.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: renk.withOpacity(0.3)),
      ),
      child: Text(
        metin,
        style: TextStyle(
          color: renk,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _bolumBasligi(String baslik, Color renk) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: renk,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          baslik,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: renk,
          ),
        ),
      ],
    );
  }
}
