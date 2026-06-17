import 'package:flutter/material.dart';
import '../models/tarif.dart';
import '../database/-veritabani_yoneticisi.dart';
import '../widgets/tarif_karti.dart';
import 'tarif_ekle_duzenle_sayfasi.dart';
import 'tarif_detay_sayfasi.dart';

class TarifListesiSayfasi extends StatefulWidget {
  final String baslangicKategorisi;

  const TarifListesiSayfasi({
    super.key,
    required this.baslangicKategorisi,
  });

  @override
  State<TarifListesiSayfasi> createState() => _TarifListesiSayfasiState();
}

class _TarifListesiSayfasiState extends State<TarifListesiSayfasi> {
  final VeritabaniYoneticisi _db = VeritabaniYoneticisi();
  final TextEditingController _aramaController = TextEditingController();

  List<Tarif> _tarifler = [];
  late String _seciliKategori;
  bool _sadeceFavoriler = false;
  bool _yukleniyor = false;

  final List<String> _kategoriler = [
    'Tümü',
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
    _seciliKategori = widget.baslangicKategorisi;
    _tarifleriYukle();
  }

  @override
  void dispose() {
    _aramaController.dispose();
    super.dispose();
  }

  Future<void> _tarifleriYukle() async {
    setState(() => _yukleniyor = true);
    try {
      List<Tarif> tarifler;
      if (_aramaController.text.isNotEmpty) {
        tarifler = await _db.tarifAra(_aramaController.text);
      } else if (_sadeceFavoriler) {
        tarifler = await _db.favorileriGetir();
      } else if (_seciliKategori == 'Tümü') {
        tarifler = await _db.tumTarifleriGetir();
      } else {
        tarifler = await _db.kategoriyeGoreTarifleriGetir(_seciliKategori);
      }
      setState(() => _tarifler = tarifler);
    } catch (e) {
      _hataGoster('Tarifler yüklenirken hata oluştu');
    } finally {
      setState(() => _yukleniyor = false);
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

  void _kategoriSecimModalGoster() {
    final textColor = const Color(0xFF4A362E);
    final greenColor = const Color(0xFF5B6E36);
    final goldColor = const Color(0xFFD0B888);
    final bgColor = const Color(0xFFFAF7F0);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Liste uzarsa sıkıntı çıkmaması için
      backgroundColor: bgColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.5,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tutamaç çizgisi
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: goldColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'Kategori Seç',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              Divider(height: 1, color: goldColor.withOpacity(0.3)),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _kategoriler.length,
                  itemBuilder: (context, index) {
                    final kategori = _kategoriler[index];
                    final secili = kategori == _seciliKategori && !_sadeceFavoriler;
                    return ListTile(
                      title: Text(
                        kategori,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: secili ? FontWeight.bold : FontWeight.w500,
                          color: secili ? greenColor : textColor,
                        ),
                      ),
                      trailing: secili
                          ? Icon(Icons.check_circle_rounded, color: greenColor)
                          : null,
                      onTap: () {
                        Navigator.pop(context);
                        setState(() {
                          _seciliKategori = kategori;
                          _sadeceFavoriler = false;
                          _aramaController.clear();
                        });
                        _tarifleriYukle();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _tarifSil(Tarif tarif) async {
    final onay = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Tarifi Sil'),
        content: Text('"${tarif.ad}" tarifini silmek istediğine emin misin?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sil', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (onay == true) {
      try {
        await _db.tarifSil(tarif.id!);
        _tarifleriYukle();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tarif silindi!'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        _hataGoster('Tarif silinirken hata oluştu');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textColor = const Color(0xFF4A362E);
    final greenColor = const Color(0xFF5B6E36);
    final goldColor = const Color(0xFFD0B888);
    final bgColor = const Color(0xFFFAF7F0);
    
    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            backgroundColor: bgColor,
            elevation: 0,
            iconTheme: IconThemeData(color: textColor),
            title: Text(
              'Tarif Listesi',
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ),

          // Arama Kutusu
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: goldColor),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  style: TextStyle(color: textColor),
                  controller: _aramaController,
                  onChanged: (_) => _tarifleriYukle(),
                  decoration: InputDecoration(
                    hintText: 'Tarif ara...',
                    hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
                    prefixIcon: Icon(Icons.search_rounded, color: greenColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: greenColor, width: 2),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ),
            ),
          ),

          // Kategori ve Favoriler butonları
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal, // Sığmazsa kaydırılabilsin diye
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: _kategoriSecimModalGoster,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: greenColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _seciliKategori == 'Tümü' ? 'Kategoriler' : _seciliKategori,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.keyboard_arrow_down_rounded, size: 24),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _sadeceFavoriler = true;
                          _seciliKategori = 'Tümü'; // Favorilere geçince kategoriyi sıfırla
                          _aramaController.clear();
                        });
                        _tarifleriYukle();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: greenColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      child: const Text(
                        'Favorilerim',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Tarif sayısı
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Text(
                _sadeceFavoriler
                    ? '❤️ ${_tarifler.length} favori tarif'
                    : '${_tarifler.length} tarif bulundu',
                style: TextStyle(
                  color: textColor.withOpacity(0.7),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Tarifler listesi
          _yukleniyor
              ? SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: greenColor,
                    ),
                  ),
                )
              : _tarifler.isEmpty
                  ? SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.restaurant_menu_rounded, size: 80, color: goldColor),
                            const SizedBox(height: 16),
                            Text(
                              'Henüz tarif yok!',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Sağ alttaki + butonuna bas\nve ilk tarifini ekle 😊',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: textColor.withOpacity(0.7)),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final tarif = _tarifler[index];
                            return TarifKarti(
                              tarif: tarif,
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        TarifDetaySayfasi(tarif: tarif),
                                  ),
                                );
                                _tarifleriYukle();
                              },
                              onSil: () => _tarifSil(tarif),
                              onDuzenle: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TarifEkleDuzenleSayfasi(
                                      tarifDuzenle: tarif,
                                    ),
                                  ),
                                );
                                _tarifleriYukle();
                              },
                              onFavoriDegistir: () async {
                                await _db.favoriDegistir(
                                    tarif.id!, !tarif.favori);
                                _tarifleriYukle();
                              },
                            );
                          },
                          childCount: _tarifler.length,
                        ),
                      ),
                    ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TarifEkleDuzenleSayfasi(),
            ),
          );
          _tarifleriYukle();
        },
        backgroundColor: greenColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label:
            const Text('Tarif Ekle', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
