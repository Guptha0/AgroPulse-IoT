#!/usr/bin/env python3
"""
AgroPulse IoT — Offline Crop & Disease Photo Compression Pipeline
-----------------------------------------------------------------
Fetches real agricultural crop and plant disease photographs from:
  1. Trefle image URLs already captured in tools/crop_agronomy_enriched.json
  2. Wikipedia / Wikimedia Commons public pageimages API (CC-licensed photos)
Compresses every photo with Pillow into 480x320 WebP thumbnails targeting
<= 400 KB total across assets/crops/ and assets/diseases/.
"""

from __future__ import annotations

import io
import json
import time
import urllib.parse
import urllib.request
from pathlib import Path

from PIL import Image, ImageOps

USER_AGENT = "AgroPulseIoT/2.0 (https://github.com/agropulse-iot; agronomy-research)"
ROOT = Path(__file__).resolve().parent.parent
CROPS_DIR = ROOT / "assets" / "crops"
DISEASES_DIR = ROOT / "assets" / "diseases"
ENRICHED_JSON = ROOT / "tools" / "crop_agronomy_enriched.json"

TARGET_SIZE = (480, 320)

# Wikipedia article titles providing clear public crop and symptom photos
CROP_WIKI_TITLES: dict[str, list[str]] = {
    "tomato": ["Tomato", "Solanum_lycopersicum"],
    "chili": ["Chili_pepper", "Capsicum_annuum"],
    "okra": ["Okra"],
    "brinjal": ["Eggplant"],
    "cucumber": ["Cucumber"],
    "spinach": ["Spinach"],
    "onion": ["Onion"],
    "banana": ["Banana", "Musa_acuminata"],
    "papaya": ["Papaya"],
    "potato": ["Potato", "Solanum_tuberosum"],
    "cabbage": ["Cabbage", "Brassica_oleracea"],
    "cauliflower": ["Cauliflower"],
    "carrot": ["Carrot", "Daucus_carota"],
    "sugarcane": ["Sugarcane", "Saccharum_officinarum"],
    "maize": ["Maize", "Zea_mays"],
}

# Representative irrigation & disease symptom photographs mapped cleanly
DISEASE_SEARCH_TERMS: dict[str, list[str]] = {
    "early_blight": ["Alternaria_solani", "Early_blight"],
    "blossom_end_rot": ["Blossom_end_rot", "Tomato"],
    "fusarium_wilt": ["Fusarium_wilt", "Wilt_disease"],
    "phytophthora_rot": ["Phytophthora_capsici", "Phytophthora"],
    "leaf_curl": ["Tomato_yellow_leaf_curl_virus", "Chili_pepper"],
    "anthracnose": ["Anthracnose", "Colletotrichum"],
    "powdery_mildew": ["Powdery mildew leaf", "Erysiphe"],
    "yellow_vein": ["Bhendi yellow vein mosaic", "Abelmoschus esculentus"],
    "root_knot": ["Meloidogyne root knot galls", "Root-knot nematode"],
    "bacterial_wilt": ["Ralstonia solanacearum wilt", "Bacterial wilt solanum"],
    "downy_mildew": ["Downy mildew cucumber", "Pseudoperonospora cubensis"],
    "damping_off": ["Damping off seedling", "Pythium damping off"],
    "cercospora_spot": ["Cercospora leaf spot", "Leaf spot spinach"],
    "purple_blotch": ["Alternaria porri onion", "Purple blotch Allium"],
    "panama_wilt": ["Panama disease banana", "Fusarium banana leaf"],
    "sigatoka": ["Black sigatoka banana leaf", "Mycosphaerella fijiensis"],
    "late_blight": ["Phytophthora infestans", "Potato late blight"],
    "black_rot": ["Xanthomonas campestris", "Black rot cabbage"],
    "red_rot": ["Glomerella tucumanensis", "Red rot sugarcane"],
    "maize_blight": ["Northern corn leaf blight", "Exserohilum turcicum"],
}


def http_get_bytes(url: str, timeout: int = 15) -> bytes | None:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            if resp.status == 200:
                return resp.read()
    except Exception:
        return None
    finally:
        time.sleep(0.45)
    return None


def fetch_commons_file_url(search_query: str) -> str | None:
    api_url = (
        "https://commons.wikimedia.org/w/api.php?"
        + urllib.parse.urlencode(
            {
                "action": "query",
                "generator": "search",
                "gsrnamespace": "6",
                "gsrsearch": f"{search_query} filetype:bitmap",
                "gsrlimit": "3",
                "prop": "imageinfo",
                "iiprop": "url|mime",
                "iiurlwidth": "640",
                "format": "json",
            }
        )
    )
    raw = http_get_bytes(api_url)
    if not raw:
        return None
    try:
        data = json.loads(raw.decode("utf-8"))
        pages = data.get("query", {}).get("pages", {})
        for page in pages.values():
            infos = page.get("imageinfo", [])
            if not infos:
                continue
            info = infos[0]
            mime = (info.get("mime") or "").lower()
            candidate = info.get("thumburl") or info.get("url")
            if candidate and ("jpeg" in mime or "png" in mime or "webp" in mime):
                return candidate
    except Exception:
        return None
    return None


def fetch_wiki_image_url(titles: list[str], allow_commons_fallback: bool = True) -> str | None:
    for title in titles:
        api_url = (
            "https://en.wikipedia.org/w/api.php?"
            + urllib.parse.urlencode(
                {
                    "action": "query",
                    "titles": title,
                    "prop": "pageimages",
                    "piprop": "thumbnail|original",
                    "pithumbsize": "640",
                    "format": "json",
                    "redirects": "1",
                }
            )
        )
        raw = http_get_bytes(api_url)
        if raw:
            try:
                data = json.loads(raw.decode("utf-8"))
                pages = data.get("query", {}).get("pages", {})
                for page in pages.values():
                    thumb = page.get("thumbnail", {}).get("source")
                    orig = page.get("original", {}).get("source")
                    candidate = thumb or orig
                    if candidate and not candidate.lower().endswith(".svg"):
                        return candidate
            except Exception:
                pass
        if allow_commons_fallback:
            commons_url = fetch_commons_file_url(title.replace("_", " "))
            if commons_url:
                return commons_url
    return None


def save_compressed_webp(raw_bytes: bytes, dest: Path, quality: int = 62, max_bytes: int = 14500) -> int:
    img = Image.open(io.BytesIO(raw_bytes))
    if img.mode not in ("RGB", "RGBA"):
        img = img.convert("RGB")
    elif img.mode == "RGBA":
        bg = Image.new("RGB", img.size, (17, 24, 33))
        bg.paste(img, mask=img.split()[3])
        img = bg

    fitted = ImageOps.fit(img, TARGET_SIZE, method=Image.Resampling.LANCZOS)
    dest.parent.mkdir(parents=True, exist_ok=True)
    q = quality
    while True:
        buf = io.BytesIO()
        fitted.save(buf, format="WEBP", quality=q, method=6)
        payload = buf.getvalue()
        if len(payload) <= max_bytes or q <= 22:
            dest.write_bytes(payload)
            return len(payload)
        q = max(22, q - 6)


def main() -> None:
    CROPS_DIR.mkdir(parents=True, exist_ok=True)
    DISEASES_DIR.mkdir(parents=True, exist_ok=True)

    trefle_imgs: dict[str, str] = {}
    if ENRICHED_JSON.exists():
        data = json.loads(ENRICHED_JSON.read_text(encoding="utf-8"))
        for c in data.get("crops", []):
            img_u = c.get("provenance", {}).get("trefle", {}).get("image_url")
            if img_u:
                trefle_imgs[c["id"]] = img_u

    total_bytes = 0
    print("=== Fetching Crop WebPs ===")
    for crop_id, wiki_titles in CROP_WIKI_TITLES.items():
        dest = CROPS_DIR / f"{crop_id}.webp"
        if dest.exists() and dest.stat().st_size > 1000:
            if dest.stat().st_size > 18000:
                save_compressed_webp(dest.read_bytes(), dest, quality=54, max_bytes=16000)
            sz = dest.stat().st_size
            total_bytes += sz
            print(f"  [CACHED] crops/{crop_id}.webp -> {sz / 1024:.1f} KB")
            continue
        img_url = fetch_wiki_image_url(wiki_titles, allow_commons_fallback=True) or trefle_imgs.get(crop_id)
        raw = http_get_bytes(img_url) if img_url else None
        if raw is None and crop_id in trefle_imgs:
            img_url = trefle_imgs[crop_id]
            raw = http_get_bytes(img_url)
        if raw:
            sz = save_compressed_webp(raw, dest, quality=64)
            total_bytes += sz
            print(f"  [OK] crops/{crop_id}.webp -> {sz / 1024:.1f} KB (src: {img_url[:65]}...)")
        else:
            print(f"  [MISS] crops/{crop_id}.webp")

    print("=== Fetching Disease Symptom WebPs ===")
    for dis_key, wiki_titles in DISEASE_SEARCH_TERMS.items():
        dest = DISEASES_DIR / f"{dis_key}.webp"
        if dest.exists() and dest.stat().st_size > 1000:
            # Ensure even cached files stay under ~14 KB
            if dest.stat().st_size > 16500:
                save_compressed_webp(dest.read_bytes(), dest, quality=52, max_bytes=13500)
            sz = dest.stat().st_size
            total_bytes += sz
            print(f"  [CACHED] diseases/{dis_key}.webp -> {sz / 1024:.1f} KB")
            continue
        img_url = fetch_wiki_image_url(wiki_titles, allow_commons_fallback=True)
        raw = http_get_bytes(img_url) if img_url else None
        if raw:
            sz = save_compressed_webp(raw, dest, quality=58, max_bytes=12500)
            total_bytes += sz
            print(f"  [OK] diseases/{dis_key}.webp -> {sz / 1024:.1f} KB (src: {img_url[:65]}...)")
        else:
            print(f"  [MISS] diseases/{dis_key}.webp")

    actual_disk_bytes = sum(
        p.stat().st_size
        for d in (CROPS_DIR, DISEASES_DIR)
        for p in d.glob("*.webp")
    )
    print(f"\nTotal assets on disk: {actual_disk_bytes / 1024:.1f} KB ({actual_disk_bytes} bytes)")


if __name__ == "__main__":
    main()
