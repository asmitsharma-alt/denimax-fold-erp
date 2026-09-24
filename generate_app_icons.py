import os
from PIL import Image, ImageDraw

res_root = os.path.join('android', 'app', 'src', 'main', 'res')
os.makedirs(res_root, exist_ok=True)

# 1. Ensure values/colors.xml
values_dir = os.path.join(res_root, 'values')
os.makedirs(values_dir, exist_ok=True)
colors_file = os.path.join(values_dir, 'colors.xml')
colors_xml_content = """<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#0E2E59</color>
</resources>
"""
with open(colors_file, 'w', encoding='utf-8') as f:
    f.write(colors_xml_content)
print('Written:', colors_file)

# 2. Ensure mipmap-anydpi-v26 xmls
anydpi_dir = os.path.join(res_root, 'mipmap-anydpi-v26')
os.makedirs(anydpi_dir, exist_ok=True)
adaptive_xml = """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
</adaptive-icon>
"""
with open(os.path.join(anydpi_dir, 'ic_launcher.xml'), 'w', encoding='utf-8') as f:
    f.write(adaptive_xml)
with open(os.path.join(anydpi_dir, 'ic_launcher_round.xml'), 'w', encoding='utf-8') as f:
    f.write(adaptive_xml)
print('Written adaptive xmls in:', anydpi_dir)

# 3. Load clean master art
master = Image.open('temp_icons/clean_master_art.png').convert('RGB')
cx, cy = 619, 605
bg = (14, 46, 89)

# Master crop box of radius 560 around (cx, cy): 1120 x 1120
crop_r = 560
crop_box = (cx - crop_r, cy - crop_r, cx + crop_r, cy + crop_r)
emblem_crop = master.crop(crop_box)

def make_adaptive_foreground(size):
    target_emblem_size = int(size * (660 / 1080))
    if target_emblem_size % 2 != 0:
        target_emblem_size += 1
    scaled = emblem_crop.resize((target_emblem_size, target_emblem_size), Image.Resampling.LANCZOS)
    canvas = Image.new('RGBA', (size, size), (*bg, 255))
    pos = ((size - target_emblem_size) // 2, (size - target_emblem_size) // 2)
    canvas.paste(scaled, pos)
    return canvas

def make_legacy_icon(size, is_round=False):
    target_emblem_size = int(size * 0.80)
    if target_emblem_size % 2 != 0:
        target_emblem_size += 1
    scaled = emblem_crop.resize((target_emblem_size, target_emblem_size), Image.Resampling.LANCZOS)
    
    icon = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    card = Image.new('RGB', (size, size), bg)
    pos = ((size - target_emblem_size) // 2, (size - target_emblem_size) // 2)
    card.paste(scaled, pos)
    
    mask = Image.new('L', (size, size), 0)
    draw = ImageDraw.Draw(mask)
    if is_round:
        draw.ellipse([1, 1, size - 2, size - 2], fill=255)
    else:
        r = max(4, int(size * 0.22))
        draw.rounded_rectangle([1, 1, size - 2, size - 2], radius=r, fill=255)
    
    icon.paste(card, (0, 0), mask)
    return icon

densities = {
    'mipmap-mdpi': {'legacy': 48, 'adaptive': 108},
    'mipmap-hdpi': {'legacy': 72, 'adaptive': 162},
    'mipmap-xhdpi': {'legacy': 96, 'adaptive': 216},
    'mipmap-xxhdpi': {'legacy': 144, 'adaptive': 324},
    'mipmap-xxxhdpi': {'legacy': 192, 'adaptive': 432},
}

for folder, dims in densities.items():
    folder_path = os.path.join(res_root, folder)
    os.makedirs(folder_path, exist_ok=True)
    
    # 1. Adaptive foreground
    fg = make_adaptive_foreground(dims['adaptive'])
    fg.save(os.path.join(folder_path, 'ic_launcher_foreground.png'))
    
    # 2. Legacy regular icon
    leg = make_legacy_icon(dims['legacy'], is_round=False)
    leg.save(os.path.join(folder_path, 'ic_launcher.png'))
    
    # 3. Legacy round icon
    leg_rnd = make_legacy_icon(dims['legacy'], is_round=True)
    leg_rnd.save(os.path.join(folder_path, 'ic_launcher_round.png'))
    
    print(f"Generated {folder}: legacy={dims['legacy']}px, adaptive={dims['adaptive']}px")

# 4. Play Store 512x512 Icon
target_emblem_size = 400
scaled_play = emblem_crop.resize((target_emblem_size, target_emblem_size), Image.Resampling.LANCZOS)
play_canvas = Image.new('RGBA', (512, 512), (*bg, 255))
pos = ((512 - target_emblem_size) // 2, (512 - target_emblem_size) // 2)
play_canvas.paste(scaled_play, pos)

play_canvas.save('play_store_512.png')
play_canvas.save(os.path.join('android', 'app', 'src', 'main', 'ic_launcher-web.png'))
print('Play store icon saved to play_store_512.png and android/app/src/main/ic_launcher-web.png')
