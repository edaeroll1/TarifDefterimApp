import os

list_file = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\screens\tarif_listesi_sayfasi.dart"
with open(list_file, 'r', encoding='utf-8') as f:
    content = f.read()

# Scaffold background
content = content.replace("backgroundColor: const Color(0xFF2C1E16)", "backgroundColor: Colors.white")

# Search Box Background & Text & Icon
content = content.replace("color: Colors.white.withOpacity(0.1)", "color: Colors.white")
content = content.replace("style: const TextStyle(color: Colors.white)", "style: const TextStyle(color: Colors.black87)")
content = content.replace("hintStyle: const TextStyle(color: Colors.white70)", "hintStyle: TextStyle(color: Colors.grey.shade500)")
content = content.replace("prefixIcon: Icon(Icons.search_rounded, color: brownColor.withOpacity(0.7))", "prefixIcon: Icon(Icons.search_rounded, color: Colors.grey.shade600)")

# Count text
content = content.replace("color: Colors.white70,\n                  fontWeight: FontWeight.w600", "color: Colors.black54,\n                  fontWeight: FontWeight.w600")

# Empty state
content = content.replace("Icon(Icons.restaurant_menu_rounded, size: 80, color: brownColor.withOpacity(0.5))", "Icon(Icons.restaurant_menu_rounded, size: 80, color: Colors.grey.shade400)")
content = content.replace("color: brownColor,\n                              )", "color: Colors.black87,\n                              )")
content = content.replace("style: TextStyle(color: Colors.white70)", "style: TextStyle(color: Colors.black54)")

with open(list_file, 'w', encoding='utf-8') as f:
    f.write(content)

card_file = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\widgets\tarif_karti.dart"
with open(card_file, 'r', encoding='utf-8') as f:
    card_content = f.read()

card_content = card_content.replace("color: const Color(0xFF3E2723)", "color: Colors.white")
card_content = card_content.replace("color: Colors.white, // Koyu kahverengi yazı", "color: Colors.black87,")
card_content = card_content.replace("color: Colors.white60,", "color: Colors.grey.shade600,")
card_content = card_content.replace("Text('Düzenle')", "Text('Düzenle', style: TextStyle(color: Colors.black87))")

with open(card_file, 'w', encoding='utf-8') as f:
    f.write(card_content)

print("Updated list and card to light theme with green accents")
