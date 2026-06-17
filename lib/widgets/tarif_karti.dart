import 'dart:io';
import 'package:flutter/material.dart';
import '../models/tarif.dart';

class TarifKarti extends StatelessWidget {
  final Tarif tarif;
  final VoidCallback onTap;
  final VoidCallback onSil;
  final VoidCallback onDuzenle;
  final VoidCallback onFavoriDegistir;

  const TarifKarti({
    super.key,
    required this.tarif,
    required this.onTap,
    required this.onSil,
    required this.onDuzenle,
    required this.onFavoriDegistir,
  });

  IconData _kategoriIkonu(String kategori) {
    switch (kategori) {
      case 'Kahvaltı': return Icons.free_breakfast_rounded;
      case 'Öğle Yemeği': return Icons.lunch_dining_rounded;
      case 'Akşam Yemeği': return Icons.dinner_dining_rounded;
      case 'Tatlı': return Icons.cake_rounded;
      case 'Atıştırmalık': return Icons.tapas_rounded;
      case 'İçecek': return Icons.local_drink_rounded;
      case 'Diyet': return Icons.spa_rounded;
      default: return Icons.restaurant_rounded;
    }
  }



  @override
  Widget build(BuildContext context) {
    final textColor = const Color(0xFF4A362E);
    final greenColor = const Color(0xFF5B6E36);
    final goldColor = const Color(0xFFD0B888);
    final bgColor = const Color(0xFFFAF7F0);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        elevation: 3,
        shadowColor: textColor.withOpacity(0.15),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Row(
            children: [
              // Sol - Fotoğraf veya Gradient İkon
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: tarif.fotografYolu != null &&
                          File(tarif.fotografYolu!).existsSync()
                      ? Image.file(
                          File(tarif.fotografYolu!),
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: greenColor,
                          child: Center(
                            child: Icon(
                              _kategoriIkonu(tarif.kategori),
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),
                ),
              ),

              // Sağ - Bilgiler
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tarif adı
                      Text(
                        tarif.ad,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          color: textColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),

                      // Kategori
                      Row(
                        children: [
                          Icon(
                            _kategoriIkonu(tarif.kategori),
                            size: 14,
                            color: greenColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            tarif.kategori,
                            style: TextStyle(
                              color: greenColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // Süre
                      if (tarif.hazirlamaSuresi > 0)
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 14,
                              color: greenColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${tarif.hazirlamaSuresi} dakika',
                              style: TextStyle(
                                color: greenColor,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),

              // Sağ - Butonlar
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Favori butonu
                    IconButton(
                      icon: Icon(
                        tarif.favori
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: tarif.favori
                            ? Colors.red.shade400
                            : goldColor,
                        size: 24,
                      ),
                      onPressed: onFavoriDegistir,
                    ),

                    // Menü butonu
                    PopupMenuButton<String>(
                      color: bgColor,
                      icon: Icon(Icons.more_vert_rounded,
                          color: greenColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      onSelected: (deger) {
                        if (deger == 'duzenle') {
                          onDuzenle();
                        } else if (deger == 'sil') {
                          onSil();
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: 'duzenle',
                          child: Row(
                            children: [
                              Icon(Icons.edit_rounded,
                                  color: greenColor, size: 20),
                              const SizedBox(width: 8),
                              Text('Düzenle', style: TextStyle(color: textColor)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'sil',
                          child: Row(
                            children: [
                              Icon(Icons.delete_rounded,
                                  color: Colors.red, size: 20),
                              SizedBox(width: 8),
                              Text('Sil',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
