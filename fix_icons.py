import os

card_file = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\widgets\tarif_karti.dart"
with open(card_file, 'r', encoding='utf-8') as f:
    content = f.read()

# The placeholder icon currently has color: const Color(0xFF2C1E16) which is the same as the background.
# We need to change the icon color to white so it's visible.
content = content.replace(
"""                          child: Center(
                            child: Icon(
                              _kategoriIkonu(tarif.kategori),
                              color: const Color(0xFF2C1E16),
                              size: 40,
                            ),""",
"""                          child: Center(
                            child: Icon(
                              _kategoriIkonu(tarif.kategori),
                              color: Colors.white,
                              size: 40,
                            ),"""
)

with open(card_file, 'w', encoding='utf-8') as f:
    f.write(content)

print("Fixed placeholder icon color")
