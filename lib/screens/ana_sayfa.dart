import 'package:flutter/material.dart';
import 'tarif_listesi_sayfasi.dart';
import 'giris_sayfasi.dart';

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Arka plan resmi
          Image.asset(
            'assets/kapak.jpg',
            fit: BoxFit.cover,
          ),
          // Çıkış Yap Butonu
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF).withOpacity(0.8),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.logout_rounded, color: Colors.white),
                    tooltip: 'Çıkış Yap',
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const GirisSayfasi()),
                        (route) => false,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          // Buton (Simgenin hemen altında kalması için)
          Align(
            alignment: const Alignment(0.0, 0.60), // 0.55 simgeye çarptığı için hafif aşağı (0.60) alındı
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TarifListesiSayfasi(
                      baslangicKategorisi: 'Tümü',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8E8E3), // Tarif Defterim yazısının arkasındaki taş/bej rengi
                shadowColor: Colors.black45, // Hafif bir gölge eklendi
                foregroundColor: const Color(0xFF2D5A27), // Yazı rengi
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 2, // Buton olduğu belli olsun diye çok hafif gölge
              ),
              child: const Text(
                'Tüm Tarifleri Gör',
                style: TextStyle(
                  fontSize: 13, // Yazı tipi 15'ten 13'e düşürüldü
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
