import os

file_path = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\screens\tarif_detay_sayfasi.dart"

with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Scaffold
content = content.replace("backgroundColor: const Color(0xFF4E342E),", "backgroundColor: Colors.white,")

# AppBar backgrounds
content = content.replace("backgroundColor: Colors.black26,", "backgroundColor: Colors.grey.shade100,")

# Back/Edit icons (Color(0xFF3E2723) was from earlier brown)
content = content.replace("color: const Color(0xFF3E2723)", "color: const Color(0xFF4E342E)")

# Empty Image Placeholder Gradient
content = content.replace("colors: [Colors.white, const Color(0xFF4E342E)],", "colors: [Colors.grey.shade100, Colors.grey.shade200],")

# Labels/Tags
content = content.replace("const Color(0xFFFFFFFF)", "const Color(0xFF4E342E)")

# Containers (Malzemeler, Yapılış)
content = content.replace("color: const Color(0xFF3E2723),", "color: Colors.grey.shade100,")
content = content.replace("color: Color(0xFFFFFFFF).withOpacity(0.1),", "color: Colors.black.withOpacity(0.05),") # Shadows

# List tile dividers/dots
content = content.replace("Divider(\n                                  height: 1,\n                                  color: Color(0xFFFFFFFF).withOpacity(0.1),", 
                          "Divider(\n                                  height: 1,\n                                  color: Colors.grey.shade300,")

content = content.replace("color: Color(0xFFFFFFFF).withOpacity(0.1),\n                                  borderRadius: BorderRadius.circular(8),",
                          "color: Colors.white,\n                                  borderRadius: BorderRadius.circular(8),")

# Text colors that might be white or too light
content = content.replace("style: const TextStyle(fontSize: 15)", "style: const TextStyle(fontSize: 15, color: Colors.black87)")
content = content.replace("color: Color(0xFF444444)", "color: Colors.black87")

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Updated tarif_detay_sayfasi.dart to light theme")
