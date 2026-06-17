import os

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib\screens"
files_to_fix = ["giris_sayfasi.dart", "kayit_ol_sayfasi.dart"]

for file in files_to_fix:
    file_path = os.path.join(base_dir, file)
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Add style: TextStyle(color: Colors.white) to TextFormField
    content = content.replace(
        "keyboardType: TextInputType.emailAddress,",
        "keyboardType: TextInputType.emailAddress,\n                    style: const TextStyle(color: Colors.white),"
    )
    content = content.replace(
        "obscureText: _sifreGizli,",
        "obscureText: _sifreGizli,\n                    style: const TextStyle(color: Colors.white),"
    )
    content = content.replace(
        "obscureText: _sifreTekrarGizli,",
        "obscureText: _sifreTekrarGizli,\n                    style: const TextStyle(color: Colors.white),"
    )

    # Add hintStyle to decoration
    content = content.replace(
        "hintText: 'E-posta Adresi',",
        "hintText: 'E-posta Adresi',\n                      hintStyle: const TextStyle(color: Colors.white70),"
    )
    content = content.replace(
        "hintText: 'Şifre',",
        "hintText: 'Şifre',\n                      hintStyle: const TextStyle(color: Colors.white70),"
    )
    content = content.replace(
        "hintText: 'Şifre Tekrar',",
        "hintText: 'Şifre Tekrar',\n                      hintStyle: const TextStyle(color: Colors.white70),"
    )

    with open(file_path, "w", encoding="utf-8") as f:
        f.write(content)
    print(f"Updated {file}")
