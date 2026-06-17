import os

def fix_file(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # Remove the wrongly placed style
    content = content.replace("hintStyle: const TextStyle(color: Colors.white70),\n                    style: const TextStyle(color: Colors.white),", "hintStyle: const TextStyle(color: Colors.white70),")
    
    # Add it to TextField
    content = content.replace("TextField(\n                  controller: _aramaController,", "TextField(\n                  style: const TextStyle(color: Colors.white),\n                  controller: _aramaController,")

    content = content.replace("style: const TextStyle(color: Colors.white),\\n                      border: OutlineInputBorder(", "border: OutlineInputBorder(")
    content = content.replace("style: const TextStyle(color: Colors.white),\n                      border: OutlineInputBorder(", "border: OutlineInputBorder(")
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\screens"
fix_file(os.path.join(base_dir, 'tarif_listesi_sayfasi.dart'))
fix_file(os.path.join(base_dir, 'tarif_ekle_duzenle_sayfasi.dart'))

print("Fixed")
