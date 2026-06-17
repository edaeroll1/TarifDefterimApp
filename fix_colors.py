import os

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib"

for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith('.dart'):
            file_path = os.path.join(root, file)
            with open(file_path, 'r', encoding='utf-8') as f:
                content = f.read()
            
            # Fix const Colors.white -> const Color(0xFFFFFFFF)
            content = content.replace('const Colors.white', 'const Color(0xFFFFFFFF)')
            # Fix Colors.white.withOpacity -> const Color(0xFFFFFFFF).withOpacity
            # But wait, withOpacity cannot be const. So we remove const before it if it exists.
            content = content.replace('const Color(0xFFFFFFFF).withOpacity', 'Color(0xFFFFFFFF).withOpacity')
            content = content.replace('Colors.white.withOpacity', 'Color(0xFFFFFFFF).withOpacity')
            
            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(content)
            print(f"Fixed {file}")
