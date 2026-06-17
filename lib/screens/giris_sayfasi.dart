import 'package:flutter/material.dart';
import '../database/veritabani_yoneticisi.dart';
import 'ana_sayfa.dart';
import 'kayit_ol_sayfasi.dart';

class GirisSayfasi extends StatefulWidget {
  const GirisSayfasi({super.key});

  @override
  State<GirisSayfasi> createState() => _GirisSayfasiState();
}

class _GirisSayfasiState extends State<GirisSayfasi> {
  final _emailController = TextEditingController();
  final _sifreController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _db = VeritabaniYoneticisi();

  bool _sifreGizli = true;
  bool _yukleniyor = false;

  Future<void> _girisYap() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _yukleniyor = true);
      
      try {
        final basarili = await _db.kullaniciGiris(
          _emailController.text.trim(),
          _sifreController.text,
        );

        if (basarili) {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AnaSayfa()),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Kullanıcı bulunamadı veya şifre hatalı!'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Bir hata oluştu: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _yukleniyor = false);
        }
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _sifreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textColor = const Color(0xFF4A362E);
    final greenColor = const Color(0xFF5B6E36);
    final goldColor = const Color(0xFFD0B888);
    final bgColor = const Color(0xFFFAF7F0);
    
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Arka plan resmi
          Image.asset(
            'assets/giris_arkaplan.jpg',
            fit: BoxFit.cover,
          ),
          // Resmin üzerine hafif karartma
          Container(
            color: Colors.black.withOpacity(0.1),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Container(
                  width: 310,
                  margin: const EdgeInsets.symmetric(vertical: 16.0),
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo Alanı
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.eco_outlined, color: greenColor, size: 28),
                            const SizedBox(width: 16),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: goldColor.withOpacity(0.5), width: 1.5),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: goldColor, width: 1),
                                ),
                                child: Icon(
                                  Icons.restaurant_menu_rounded,
                                  size: 32,
                                  color: greenColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Icon(Icons.eco_outlined, color: greenColor, size: 28),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Başlık
                        Text(
                          'Hoş Geldiniz',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Georgia',
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        // Ayırıcı Yaprak
                        Icon(Icons.spa, color: goldColor, size: 20),
                        
                        const SizedBox(height: 12),
                        Text(
                          'Tarif defterinize ulaşmak için giriş\nyapın.',
                          style: TextStyle(
                            fontSize: 15,
                            color: greenColor,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),

                        // E-posta alanı
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'E-posta Adresi',
                            hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
                            prefixIcon: Icon(Icons.email_outlined, color: greenColor),
                            filled: true,
                            fillColor: bgColor,
                            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: goldColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: goldColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: greenColor, width: 2),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: Colors.red.shade300),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Lütfen e-posta adresinizi girin';
                            }
                            if (!value.contains('@')) {
                              return 'Geçerli bir e-posta adresi girin';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),

                        // Şifre alanı
                        TextFormField(
                          controller: _sifreController,
                          obscureText: _sifreGizli,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'Şifre',
                            hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
                            prefixIcon: Icon(Icons.lock_outline, color: greenColor),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _sifreGizli ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: textColor.withOpacity(0.6),
                              ),
                              onPressed: () {
                                setState(() {
                                  _sifreGizli = !_sifreGizli;
                                });
                              },
                            ),
                            filled: true,
                            fillColor: bgColor,
                            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: goldColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: goldColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: greenColor, width: 2),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(color: Colors.red.shade300),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Lütfen şifrenizi girin';
                            }
                            if (value.length < 6) {
                              return 'Şifreniz en az 6 karakter olmalıdır';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Giriş Yap Butonu
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _yukleniyor ? null : _girisYap,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: greenColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 2,
                            ),
                            child: _yukleniyor
                                ? const CircularProgressIndicator(color: Colors.white)
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.eco, color: Colors.white.withOpacity(0.8), size: 20),
                                      const SizedBox(width: 12),
                                      const Text(
                                        'Giriş Yap',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(Icons.eco, color: Colors.white.withOpacity(0.8), size: 20),
                                    ],
                                  ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Ayırıcı Yaprak
                        Icon(Icons.spa, color: goldColor, size: 16),
                        const SizedBox(height: 12),
                        
                        // Kayıt Ol Metni
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Hesabınız yok mu?',
                              style: TextStyle(color: textColor.withOpacity(0.8)),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const KayitOlSayfasi(),
                                  ),
                                );
                              },
                              child: Text(
                                'Kayıt Ol',
                                style: TextStyle(
                                  color: greenColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
