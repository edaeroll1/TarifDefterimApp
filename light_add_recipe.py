import os

file_path = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\screens\tarif_ekle_duzenle_sayfasi.dart"

with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Scaffold background
content = content.replace("backgroundColor: Colors.black87,", "backgroundColor: Colors.white,")

# AppBar
content = content.replace(
"""      appBar: AppBar(
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,""",
"""      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF4E342E),"""
)

# Photo Area background & border
content = content.replace("color: Colors.white,\n          borderRadius: BorderRadius.circular(20),\n          border: Border.all(\n            color: Color(0xFFFFFFFF).withOpacity(0.3)", 
                          "color: Colors.grey.shade50,\n          borderRadius: BorderRadius.circular(20),\n          border: Border.all(\n            color: Colors.grey.shade300")
content = content.replace("boxShadow: [\n            BoxShadow(\n              color: Color(0xFFFFFFFF).withOpacity(0.1)",
                          "boxShadow: [\n            BoxShadow(\n              color: Colors.black.withOpacity(0.05)")

# Photo Area Icons & Text
content = content.replace("Icon(Icons.add_a_photo,\n                      size: 48, color: Color(0xFFFFFFFF).withOpacity(0.5))",
                          "Icon(Icons.add_a_photo,\n                      size: 48, color: Colors.grey.shade400)")
content = content.replace("color: Color(0xFFFFFFFF).withOpacity(0.8)", "color: Colors.grey.shade700")

# TextFields
content = content.replace("style: const TextStyle(color: Colors.white),", "style: const TextStyle(color: Colors.black87),")
content = content.replace("fillColor: Colors.white.withOpacity(0.1),", "fillColor: Colors.grey.shade100,")
content = content.replace("borderSide: BorderSide(color: Color(0xFFFFFFFF).withOpacity(0.2)),", "borderSide: BorderSide(color: Colors.grey.shade300),")
content = content.replace("const BorderSide(color: Colors.white, width: 2),", "const BorderSide(color: Color(0xFF4E342E), width: 2),")

# Dropdown / Kategori
content = content.replace("border: Border.all(color: Color(0xFFFFFFFF).withOpacity(0.2)),", "border: Border.all(color: Colors.grey.shade300),")
content = content.replace("color: Colors.white", "color: Colors.black87") # Be careful here, some might be button texts
# Re-fix the button text and modal icons
content = content.replace("CircularProgressIndicator(color: Colors.black87)", "CircularProgressIndicator(color: Colors.white)")
content = content.replace("color: Colors.black87,\n                          )", "color: Colors.white,\n                          )")

# Modal icons and texts
content = content.replace("Icon(Icons.photo_library,\n                  color: Colors.black87)", "Icon(Icons.photo_library,\n                  color: const Color(0xFF4E342E))")
content = content.replace("Icon(Icons.camera_alt,\n                  color: Colors.black87)", "Icon(Icons.camera_alt,\n                  color: const Color(0xFF4E342E))")

# Modal background
content = content.replace(
"""    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(""",
"""    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder("""
)

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Updated tarif_ekle_duzenle_sayfasi.dart to light theme")
