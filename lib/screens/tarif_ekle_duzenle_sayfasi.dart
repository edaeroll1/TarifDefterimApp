import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/tarif.dart';
import '../database/veritabani_yoneticisi.dart';

class TarifEkleDuzenleSayfasi extends StatefulWidget {
  final Tarif? tarifDuzenle;

  const TarifEkleDuzenleSayfasi({super.key, this.tarifDuzenle});

  @override
  State<TarifEkleDuzenleSayfasi> createState() =>
      _TarifEkleDuzenleSayfasiState();
}

class _TarifEkleDuzenleSayfasiState extends State<TarifEkleDuzenleSayfasi> {
  final _formAnahtari = GlobalKey<FormState>();
  final VeritabaniYoneticisi _db = VeritabaniYoneticisi();

  // Renkler
  final textColor = const Color(0xFF4A362E);
  final greenColor = const Color(0xFF5B6E36);
  final goldColor = const Color(0xFFD0B888);
  final bgColor = const Color(0xFFFAF7F0);

  // Form kontrolcüleri
  final _adController = TextEditingController();
  final _malzemelerController = TextEditingController();
  final _yapilisController = TextEditingController();
  final _sureController = TextEditingController();

  String _seciliKategori = 'Kahvaltı';
  String? _fotografYolu;
  bool _kaydediliyor = false;

  final List<String> _kategoriler = [
    'Kahvaltı',
    'Öğle Yemeği',
    'Akşam Yemeği',
    'Tatlı',
    'Atıştırmalık',
    'İçecek',
    'Diyet',
  ];

  @override
  void initState() {
    super.initState();
    // Düzenleme modunda mevcut verileri doldur
    if (widget.tarifDuzenle != null) {
      final tarif = widget.tarifDuzenle!;
      _adController.text = tarif.ad;
      _malzemelerController.text = tarif.malzemeler;
      _yapilisController.text = tarif.yapilis;
      _sureController.text = tarif.hazirlamaSuresi.toString();
      _seciliKategori = tarif.kategori;
      _fotografYolu = tarif.fotografYolu;
    }
  }

  @override
  void dispose() {
    _adController.dispose();
    _malzemelerController.dispose();
    _yapilisController.dispose();
    _sureController.dispose();
    super.dispose();
  }

  // Galeriden fotoğraf seç
  Future<void> _fotografSec() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? resim =
          await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (resim != null) {
        setState(() => _fotografYolu = resim.path);
      }
    } catch (e) {
      _hataGoster('Fotoğraf seçilirken hata oluştu');
    }
  }

  // Kameradan fotoğraf çek
  Future<void> _fotografCek() async {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      return _fotografSec();
    }

    try {
      final ImagePicker picker = ImagePicker();
      final XFile? resim =
          await picker.pickImage(source: ImageSource.camera, imageQuality: 80);
      if (resim != null) {
        setState(() => _fotografYolu = resim.path);
      }
    } catch (e) {
      _hataGoster('Fotoğraf çekilirken hata oluştu');
    }
  }

  void _hataGoster(String mesaj) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mesaj),
        backgroundColor: Colors.red.shade400,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _kaydet() async {
    // Form doğrulama
    if (!_formAnahtari.currentState!.validate()) return;

    setState(() => _kaydediliyor = true);

    try {
      final tarif = Tarif(
        id: widget.tarifDuzenle?.id,
        ad: _adController.text.trim(),
        kategori: _seciliKategori,
        malzemeler: _malzemelerController.text.trim(),
        yapilis: _yapilisController.text.trim(),
        fotografYolu: _fotografYolu,
        favori: widget.tarifDuzenle?.favori ?? false,
        hazirlamaSuresi: int.tryParse(_sureController.text) ?? 0,
      );

      if (widget.tarifDuzenle == null) {
        await _db.tarifEkle(tarif);
      } else {
        await _db.tarifGuncelle(tarif);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.tarifDuzenle == null
                ? '✅ Tarif eklendi!'
                : '✅ Tarif güncellendi!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      _hataGoster('Tarif kaydedilirken hata oluştu: $e');
    } finally {
      if (mounted) setState(() => _kaydediliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final duzenlemeModu = widget.tarifDuzenle != null;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        title: Text(
          duzenlemeModu ? 'Tarifi Düzenle' : 'Yeni Tarif',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Form(
        key: _formAnahtari,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fotoğraf alanı
              _fotografAlani(),
              const SizedBox(height: 20),

              // Tarif adı
              _baslikMetin('Tarif Adı'),
              const SizedBox(height: 8),
              _textField(
                controller: _adController,
                hinText: 'Örn: Analı Koçlu Çorba',
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Lütfen tarif adı girin';
                  }
                  if (v.trim().length < 2) {
                    return 'Tarif adı en az 2 karakter olmalı';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Kategori seçimi
              _baslikMetin('Kategori'),
              const SizedBox(height: 8),
              _kategoriSecici(),
              const SizedBox(height: 20),

              // Hazırlama süresi
              _baslikMetin('Hazırlama Süresi (dakika)'),
              const SizedBox(height: 8),
              _textField(
                controller: _sureController,
                hinText: 'Örn: 30',
                klavyeTipi: TextInputType.number,
                validator: (v) {
                  if (v != null && v.isNotEmpty) {
                    if (int.tryParse(v) == null) {
                      return 'Geçerli bir sayı girin';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Malzemeler
              _baslikMetin('Malzemeler'),
              const SizedBox(height: 4),
              Text(
                'Her malzemeyi ayrı satıra yazın',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
              const SizedBox(height: 8),
              _textField(
                controller: _malzemelerController,
                hinText: '2 adet soğan\n3 diş sarımsak\n1 kg domates\n...',
                satirSayisi: 5,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Lütfen malzemeleri girin';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Yapılış
              _baslikMetin('Yapılışı'),
              const SizedBox(height: 8),
              _textField(
                controller: _yapilisController,
                hinText:
                    'Adım adım tarifi buraya yaz...',
                satirSayisi: 7,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Lütfen yapılışı girin';
                  }
                  if (v.trim().length < 10) {
                    return 'Yapılış en az 10 karakter olmalı';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Kaydet butonu
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _kaydediliyor ? null : _kaydet,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: greenColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                  ),
                  child: _kaydediliyor
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          duzenlemeModu ? 'Güncelle' : 'Tarifi Kaydet',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fotografAlani() {
    return GestureDetector(
      onTap: () => _fotografSecenekleri(),
      child: Container(
        width: double.infinity,
        height: 200,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: goldColor,
            width: 2,
            style: BorderStyle.solid,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: _fotografYolu != null && File(_fotografYolu!).existsSync()
            ? ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.file(File(_fotografYolu!), fit: BoxFit.cover),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => setState(() => _fotografYolu = null),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(Icons.close,
                              color: Colors.black87, size: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo,
                      size: 48, color: greenColor),
                  const SizedBox(height: 8),
                  Text(
                    'Fotoğraf Ekle',
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Galeriden seç veya kamerayla çek',
                    style: TextStyle(
                        color: textColor.withOpacity(0.6), fontSize: 12),
                  ),
                ],
              ),
      ),
    );
  }

  void _fotografSecenekleri() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Fotoğraf Ekle',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.photo_library,
                  color: greenColor),
              title: const Text('Galeriden Seç'),
              onTap: () {
                Navigator.pop(context);
                _fotografSec();
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt,
                  color: greenColor),
              title: const Text('Kamerayla Çek'),
              onTap: () {
                Navigator.pop(context);
                _fotografCek();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _baslikMetin(String metin) {
    return Text(
      metin,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
        color: textColor,
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hinText,
    int satirSayisi = 1,
    TextInputType klavyeTipi = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      style: TextStyle(color: textColor),
                    controller: controller,
      maxLines: satirSayisi,
      keyboardType: klavyeTipi,
      validator: validator,
      decoration: InputDecoration(
        hintText: hinText,
        hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
        filled: true,
        fillColor: bgColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: goldColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: goldColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: greenColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.red.shade300),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _kategoriSecici() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: goldColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _seciliKategori,
          isExpanded: true,
          icon:
              Icon(Icons.keyboard_arrow_down, color: greenColor),
          items: _kategoriler.map((k) {
            return DropdownMenuItem(value: k, child: Text(k));
          }).toList(),
          onChanged: (deger) {
            if (deger != null) setState(() => _seciliKategori = deger);
          },
        ),
      ),
    );
  }
}
