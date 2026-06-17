import os

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\screens"
files_to_fix = ["giris_sayfasi.dart", "kayit_ol_sayfasi.dart"]
new_color = "const Color(0xFF2C1E16)"

for file in files_to_fix:
    file_path = os.path.join(base_dir, file)
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Replace Colors.black with the new dark espresso brown color
    content = content.replace("Colors.black.withOpacity(0.4)", f"{new_color}.withOpacity(0.6)")
    content = content.replace("Colors.black.withOpacity(0.75)", f"{new_color}.withOpacity(0.85)")

    with open(file_path, "w", encoding="utf-8") as f:
        f.write(content)
    print(f"Updated {file}")
