import os
import re

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib"

# Dictionary for file specific replacements
replacements = {
    "lib/screens/tarif_listesi_sayfasi.dart": [
        (r"backgroundColor: const Color\(0xFFFAF3E0\)", "backgroundColor: const Color(0xFF2C1E16)"),
        (r"final brownColor = const Color\(0xFFFFFFFF\);", "final brownColor = Colors.white;"),
        (r"color: Colors\.white,(\s+)borderRadius: BorderRadius\.circular\(20\),", r"color: Colors.white.withOpacity(0.1),\1borderRadius: BorderRadius.circular(20),"),
        (r"hintStyle: TextStyle\(color: Colors\.grey\.shade400\),", "hintStyle: const TextStyle(color: Colors.white70),\n                    style: const TextStyle(color: Colors.white),"),
        (r"backgroundColor: const Color\(0xFFFFFDF8\),", "backgroundColor: const Color(0xFF3E2723),"),
        (r"color: Colors\.black87,", "color: Colors.white70,"),
        (r"backgroundColor: const Color\(0xFFFFFFFF\)", "backgroundColor: const Color(0xFF4CAF50)"),
        (r"color: Colors\.black\.withOpacity\(0\.05\)", "color: Colors.black26"),
        (r"color: brownColor\.withOpacity\(0\.7\)", "color: Colors.white70"),
    ],
    "lib/widgets/tarif_karti.dart": [
        (r"color: const Color\(0xFFFFFDF8\)", "color: const Color(0xFF3E2723)"),
        (r"color: Color\(0xFF3E2723\)", "color: Colors.white"),
        (r"color: Colors\.grey\.shade600", "color: Colors.white60"),
        (r"Color\(0xFF8B6914\)", "Color(0xFF4CAF50)"),
        (r"color: Colors\.black87", "color: Colors.white"),
    ],
    "lib/screens/tarif_ekle_duzenle_sayfasi.dart": [
        (r"backgroundColor: const Color\(0xFFFAF3E0\)", "backgroundColor: const Color(0xFF2C1E16)"),
        (r"backgroundColor: Colors\.white", "backgroundColor: const Color(0xFF3E2723)"),
        (r"fillColor: Colors\.white", "fillColor: Colors.white.withOpacity(0.1)"),
        (r"color: Colors\.black87", "color: Colors.white"),
        (r"color: Colors\.black54", "color: Colors.white70"),
        (r"color: Colors\.grey\.shade600", "color: Colors.white70"),
        (r"Color\(0xFF8B6914\)", "Color(0xFF4CAF50)"),
        (r"backgroundColor: const Color\(0xFFFFFFFF\)", "backgroundColor: const Color(0xFF4CAF50)"),
        (r"border: OutlineInputBorder\((\s+)borderRadius", r"style: const TextStyle(color: Colors.white),\n                      border: OutlineInputBorder(\1borderRadius"),
        (r"TextFormField\((\s+)controller", r"TextFormField(\1style: const TextStyle(color: Colors.white),\n                    controller"),
    ],
    "lib/screens/tarif_detay_sayfasi.dart": [
        (r"backgroundColor: const Color\(0xFFFAF3E0\)", "backgroundColor: const Color(0xFF2C1E16)"),
        (r"color: Colors\.white", "color: const Color(0xFF3E2723)"),
        (r"color: Colors\.black87", "color: Colors.white"),
        (r"color: Colors\.black54", "color: Colors.white70"),
        (r"color: Colors\.grey\.shade600", "color: Colors.white70"),
        (r"backgroundColor: const Color\(0xFFFFFFFF\)", "backgroundColor: const Color(0xFF4CAF50)"),
        (r"Color\(0xFF8B6914\)", "Color(0xFF4CAF50)"),
    ],
    "lib/screens/ana_sayfa.dart": [
        (r"backgroundColor: Colors\.white", "backgroundColor: const Color(0xFF2C1E16)"),
        (r"selectedItemColor: Color\(0xFFFFFFFF\)", "selectedItemColor: const Color(0xFF4CAF50)"),
        (r"unselectedItemColor: Colors\.grey", "unselectedItemColor: Colors.white60"),
        (r"Color\(0xFF8B6914\)", "Color(0xFF4CAF50)"),
    ]
}

for rel_path, rep_list in replacements.items():
    full_path = os.path.join(r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri", rel_path)
    if os.path.exists(full_path):
        with open(full_path, 'r', encoding='utf-8') as f:
            content = f.read()
            
        for old, new in rep_list:
            content = re.sub(old, new, content)
            
        with open(full_path, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated {rel_path}")
    else:
        print(f"File not found: {rel_path}")
