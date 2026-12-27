#!/usr/bin/env python3
"""Generate ikon launcher Android Skykomputer.

Desain sama dengan web/favicon.svg: kotak membulat teal, tas belanja putih,
pegangan navy. Folder android/ dibuat ulang oleh workflow CI setiap build,
jadi ikon digenerate di sini, bukan disimpan sebagai PNG di repo.
"""
from pathlib import Path

from PIL import Image, ImageDraw

TEAL = (14, 124, 140, 255)      # #0E7C8C
NAVY = (10, 46, 74, 255)        # #0A2E4A
WHITE = (255, 255, 255, 255)

RES = Path("android/app/src/main/res")
SIZES = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}


def draw_icon(size: int) -> Image.Image:
    scale = 8  # supersampling supaya tepi halus
    s = size * scale
    img = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    # Latar kotak membulat (proporsi favicon 64x64, radius 14).
    d.rounded_rectangle([0, 0, s - 1, s - 1], radius=int(s * 14 / 64), fill=TEAL)
    # Tas belanja putih: trapesium dari titik favicon (18,22)-(46,22)-(43,46)-(21,46).
    bag = [(s * x / 64, s * y / 64) for x, y in [(18, 22), (46, 22), (43, 46), (21, 46)]]
    d.polygon(bag, fill=WHITE)
    # Pegangan tas: busur navy di atas tas.
    box = [s * 25 / 64, s * 15 / 64, s * 39 / 64, s * 29 / 64]
    d.arc(box, start=180, end=360, fill=NAVY, width=max(2, int(s * 4 / 64)))
    return img.resize((size, size), Image.LANCZOS)


def main() -> None:
    for folder, size in SIZES.items():
        target = RES / folder
        target.mkdir(parents=True, exist_ok=True)
        draw_icon(size).save(target / "ic_launcher.png")
        print(f"ikon {folder}/ic_launcher.png ({size}x{size})")

    # Ikon adaptif (Android 8+): latar teal + foreground vektor tas belanja.
    anydpi = RES / "mipmap-anydpi-v26"
    anydpi.mkdir(parents=True, exist_ok=True)
    adaptive = """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
"""
    (anydpi / "ic_launcher.xml").write_text(adaptive)
    (anydpi / "ic_launcher_round.xml").write_text(adaptive)

    values = RES / "values"
    values.mkdir(parents=True, exist_ok=True)
    (values / "ic_launcher_background.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        "<resources>\n"
        '    <color name="ic_launcher_background">#0E7C8C</color>\n'
        "</resources>\n"
    )

    drawable = RES / "drawable"
    drawable.mkdir(parents=True, exist_ok=True)
    (drawable / "ic_launcher_foreground.xml").write_text(
        """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <!-- Tas belanja putih di zona aman ikon adaptif -->
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M34,42 L74,42 L70,78 L38,78 Z" />
    <!-- Pegangan tas navy -->
    <path
        android:strokeColor="#0A2E4A"
        android:strokeWidth="5"
        android:strokeLineCap="round"
        android:fillColor="#00000000"
        android:pathData="M44,42 A10,10 0 0,1 64,42" />
</vector>
"""
    )
    print("ikon adaptif mipmap-anydpi-v26 selesai")


if __name__ == "__main__":
    main()
