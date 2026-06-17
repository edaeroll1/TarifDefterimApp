import os

files_to_update = {
    'lib/screens/giris_sayfasi.dart': [
        ('final brownColor = const Color(0xFF8B6914);', 'final primaryColor = Colors.white;\n    final accentColor = const Color(0xFFD84315);'),
        ('brownColor.withOpacity', 'primaryColor.withOpacity'),
        ('color: brownColor', 'color: primaryColor'),
        ('backgroundColor: brownColor', 'backgroundColor: accentColor'),
        ('shadowColor: brownColor', 'shadowColor: accentColor'),
        ('color: const Color(0xFFFAF3E0).withOpacity(0.92)', 'color: Colors.black.withOpacity(0.75)'),
        ('fillColor: Colors.white', 'fillColor: Colors.white.withOpacity(0.1)'),
        ('borderSide: BorderSide(color: brownColor, width: 2)', 'borderSide: BorderSide(color: accentColor, width: 2)'),
        ('color: Colors.white', 'color: Colors.white'), # keep white text
    ],
    'lib/screens/kayit_ol_sayfasi.dart': [
        ('final brownColor = const Color(0xFF8B6914);', 'final primaryColor = Colors.white;\n    final accentColor = const Color(0xFFD84315);'),
        ('brownColor.withOpacity', 'primaryColor.withOpacity'),
        ('color: brownColor', 'color: primaryColor'),
        ('backgroundColor: brownColor', 'backgroundColor: accentColor'),
        ('shadowColor: brownColor', 'shadowColor: accentColor'),
        ('color: const Color(0xFFFAF3E0).withOpacity(0.92)', 'color: Colors.black.withOpacity(0.75)'),
        ('fillColor: Colors.white', 'fillColor: Colors.white.withOpacity(0.1)'),
        ('borderSide: BorderSide(color: brownColor, width: 2)', 'borderSide: BorderSide(color: accentColor, width: 2)'),
    ],
    'lib/widgets/tarif_karti.dart': [
        ('const Color(0xFF8B6914)', 'Colors.white'),
        ('color: Colors.white', 'color: const Color(0xFFD84315)'), # flip the card icon text
        ('Colors.white.withOpacity', 'const Color(0xFFD84315).withOpacity'),
    ],
    'lib/screens/tarif_listesi_sayfasi.dart': [
        ('Color(0xFF8B6914)', 'Colors.white'),
        ('final brownColor = const Color(0xFF8B6914);', 'final brownColor = Colors.white;\n    final accentColor = const Color(0xFFD84315);'),
        ('backgroundColor: const Color(0xFF8B6914)', 'backgroundColor: const Color(0xFFD84315)'),
        ('color: const Color(0xFF8B6914)', 'color: Colors.white'),
    ],
    'lib/screens/tarif_ekle_duzenle_sayfasi.dart': [
        ('Color(0xFF8B6914)', 'Colors.white'),
        ('backgroundColor: const Color(0xFF8B6914)', 'backgroundColor: const Color(0xFFD84315)'),
        ('const Color(0xFFFAF3E0)', 'Colors.black87'),
    ],
    'lib/screens/tarif_detay_sayfasi.dart': [
        ('Color(0xFF8B6914)', 'Colors.white'),
        ('Color(0xFFB58E2E)', 'const Color(0xFFD84315)'),
        ('backgroundColor: const Color(0xFF8B6914)', 'backgroundColor: const Color(0xFFD84315)'),
    ],
    'lib/screens/ana_sayfa.dart': [
        ('Color(0xFF8B6914)', 'Colors.white'),
    ]
}

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri"

for rel_path, replacements in files_to_update.items():
    file_path = os.path.join(base_dir, rel_path)
    if os.path.exists(file_path):
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
            
        for old_str, new_str in replacements:
            content = content.replace(old_str, new_str)
            
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated {rel_path}")
    else:
        print(f"File not found: {rel_path}")
