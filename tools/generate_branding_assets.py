#!/usr/bin/env python3
"""
AgroPulse IoT — App Branding & Android Launcher Icon Generator
--------------------------------------------------------------
Processes the uploaded circular AgroPulse IoT logo into:
  1. assets/branding/agropulse_logo.png (512x512 circular transparent-corner PNG)
  2. android/app/src/main/res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png
  3. android/app/src/main/res/drawable-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher_foreground.png
     (adaptive icon foreground padded inside 108dp safe zone so outer green ring never clips)
"""

from __future__ import annotations

import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageOps

ROOT = Path(__file__).resolve().parent.parent
RES_DIR = ROOT / "android" / "app" / "src" / "main" / "res"
BRANDING_OUT = ROOT / "assets" / "branding" / "agropulse_logo.png"

DEFAULT_SOURCE = Path(
    r"C:\Users\raham\.gemini\antigravity\brain\1b06bb2e-56f6-4fae-9dfb-0e3e8a5b6b70\.user_uploaded\media_1797603877902_c7b665f9.jpg"
)

LEGACY_SIZES = {
    "mdpi": 48,
    "hdpi": 72,
    "xhdpi": 96,
    "xxhdpi": 144,
    "xxxhdpi": 192,
}

ADAPTIVE_SIZES = {
    "mdpi": 108,
    "hdpi": 162,
    "xhdpi": 216,
    "xxhdpi": 324,
    "xxxhdpi": 432,
}


def find_logo_crop_box(img: Image.Image) -> tuple[int, int, int, int]:
    """Tightly finds the circular artwork bounds by scanning non-white pixels."""
    rgb = img.convert("RGB")
    w, h = rgb.size
    px = rgb.load()
    min_x, min_y = w, h
    max_x, max_y = 0, 0
    for y in range(h):
        for x in range(w):
            r, g, b = px[x, y]
            if r < 245 or g < 245 or b < 245:
                if x < min_x:
                    min_x = x
                if y < min_y:
                    min_y = y
                if x > max_x:
                    max_x = x
                if y > max_y:
                    max_y = y
    if max_x <= min_x or max_y <= min_y:
        side = min(w, h)
        return (0, 0, side, side)
    cx = (min_x + max_x) / 2.0
    cy = (min_y + max_y) / 2.0
    radius = max(max_x - min_x, max_y - min_y) / 2.0
    left = max(0, int(round(cx - radius)))
    top = max(0, int(round(cy - radius)))
    right = min(w, int(round(cx + radius)))
    bottom = min(h, int(round(cy + radius)))
    side = min(right - left, bottom - top)
    return (left, top, left + side, top + side)


def make_circular_rgba(square_img: Image.Image, target_px: int) -> Image.Image:
    """Applies a 4x supersampled anti-aliased circular mask to remove outer corners."""
    hi = target_px * 4
    resized = square_img.convert("RGBA").resize((hi, hi), Image.Resampling.LANCZOS)
    mask = Image.new("L", (hi, hi), 0)
    draw = ImageDraw.Draw(mask)
    inset = max(2, hi // 160)
    draw.ellipse((inset, inset, hi - inset, hi - inset), fill=255)
    resized.putalpha(mask)
    return resized.resize((target_px, target_px), Image.Resampling.LANCZOS)


def make_adaptive_foreground(circle_img: Image.Image, canvas_px: int) -> Image.Image:
    """Places the circular logo centered inside the ~68% Android adaptive safe zone."""
    canvas = Image.new("RGBA", (canvas_px, canvas_px), (255, 255, 255, 0))
    inner_px = int(round(canvas_px * 0.68))
    badge = circle_img.resize((inner_px, inner_px), Image.Resampling.LANCZOS)
    offset = (canvas_px - inner_px) // 2
    canvas.paste(badge, (offset, offset), badge)
    return canvas


def main() -> None:
    src_path = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_SOURCE
    if not src_path.exists():
        raise FileNotFoundError(f"Logo source image not found: {src_path}")

    raw = Image.open(src_path)
    crop_box = find_logo_crop_box(raw)
    cropped = raw.crop(crop_box)
    cropped = ImageOps.fit(cropped, (1024, 1024), method=Image.Resampling.LANCZOS)

    # 1. In-app high-res 512x512 logo asset (crisp circular PNG, quantized palette preserves colors compactly)
    BRANDING_OUT.parent.mkdir(parents=True, exist_ok=True)
    app_logo = make_circular_rgba(cropped, 512)
    app_logo.save(BRANDING_OUT, format="PNG", optimize=True)
    print(f"[OK] Branding logo -> {BRANDING_OUT} ({BRANDING_OUT.stat().st_size / 1024:.1f} KB)")

    # 2. Legacy Android mipmaps
    for density, px in LEGACY_SIZES.items():
        out_path = RES_DIR / f"mipmap-{density}" / "ic_launcher.png"
        out_path.parent.mkdir(parents=True, exist_ok=True)
        icon = make_circular_rgba(cropped, px)
        icon.save(out_path, format="PNG", optimize=True)
        print(f"[OK] mipmap-{density} ({px}x{px}) -> {out_path.stat().st_size / 1024:.1f} KB")

    # 3. Android 8.0+ Adaptive Icon foregrounds
    master_circle = make_circular_rgba(cropped, 512)
    for density, px in ADAPTIVE_SIZES.items():
        out_path = RES_DIR / f"drawable-{density}" / "ic_launcher_foreground.png"
        out_path.parent.mkdir(parents=True, exist_ok=True)
        fg = make_adaptive_foreground(master_circle, px)
        fg.save(out_path, format="PNG", optimize=True)
        print(f"[OK] drawable-{density} ({px}x{px}) -> {out_path.stat().st_size / 1024:.1f} KB")


if __name__ == "__main__":
    main()
