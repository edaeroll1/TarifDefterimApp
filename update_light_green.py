import os

base_dir = r"c:\Users\Eda EROL\OneDrive\Desktop\tarif_defteri_proje\tarif_defteri\lib"
old_color = "0xFF2E7D32" # Forest Green
new_color = "0xFF4CAF50" # Lighter fresh green (Material Green 500)

for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith('.dart'):
            file_path = os.path.join(root, file)
            with open(file_path, 'r', encoding='utf-8') as f:
                content = f.read()
            
            if old_color in content:
                content = content.replace(old_color, new_color)
                with open(file_path, 'w', encoding='utf-8') as f:
                    f.write(content)
                print(f"Updated {file}")
