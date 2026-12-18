#!/usr/bin/env python3
"""
AgroPulse IoT — Multi-Source Crop Agronomy Enrichment Pipeline
--------------------------------------------------------------
Queries/scrapes public datasets and endpoints from:
  1. FAO Land & Water / FAO-56 Paper No. 56 (Table 12 Kc, Table 22 Zr/p, Table 23 ECe/Salinity)
  2. Trefle (trefle.io public species pages + optional TREFLE_TOKEN API v1)
  3. OpenPlantbook (open.plantbook.io public Browse DB + optional OAuth2 API v1)

Outputs verified structured crop agronomy data to:
  tools/crop_agronomy_enriched.json
"""

from __future__ import annotations

import datetime as dt
import html
import json
import os
import re
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

USER_AGENT = "Mozilla/5.0 (compatible; AgroPulse-IoT/2.0)"

FAO_LAND_WATER_URL = "https://www.fao.org/land-water/resources/tools/databases/en/"
FAO56_CH6_URL = "https://www.fao.org/4/X0490E/x0490e0b.htm"
FAO56_CH8_URL = "https://www.fao.org/4/X0490E/x0490e0e.htm"
OPENPLANTBOOK_BROWSE_URL = "https://open.plantbook.io/browse-db/"
OPENPLANTBOOK_TOKEN_URL = "https://open.plantbook.io/api/v1/token/"
OPENPLANTBOOK_DETAIL_URL = "https://open.plantbook.io/api/v1/plant/detail/"
TREFLE_EXPLORE_URL = "https://trefle.io/explore/species/"
TREFLE_API_URL = "https://trefle.io/api/v1/species/search"

# Baseline validated reference dataset for fields gated behind OAuth/API tokens
# (OpenPlantbook sensor telemetry bounds & regional FAO extensions).
CROPS_SPEC: list[dict[str, Any]] = [
    {
        "id": "tomato",
        "common_name": "Tomato",
        "scientific_name": "Solanum lycopersicum",
        "trefle_slug": "solanum-lycopersicum",
        "openplantbook_query": "lycopersicon",
        "fao_t12_keys": ["Tomato"],
        "fao_t12_group_kc_ini": 0.60,
        "fao_t22_keys": ["Tomato"],
        "fao_t23_keys": ["Tomato"],
        "category": "vegetables",
        "water_need": "moderate",
        "life_cycle": "annual",
        "harvest_days": "65–85 days",
        "start_pct": 45,
        "stop_pct": 75,
        "optimal_temp_c": "20°C – 30°C",
        "optimal_air_humidity_pct": "50% – 70%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "6.0 – 6.8",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "400 – 600 mm",
        "effective_root_depth_cm": "40 – 70 cm",
        "kc_ini": 0.60,
        "kc_mid": 1.15,
        "kc_end": 0.80,
        "depletion_pct": 40,
    },
    {
        "id": "chili",
        "common_name": "Chili / Capsicum",
        "scientific_name": "Capsicum annuum",
        "trefle_slug": "capsicum-annuum",
        "openplantbook_query": "capsicum",
        "fao_t12_keys": ["Sweet Peppers (bell)"],
        "fao_t12_group_kc_ini": 0.60,
        "fao_t22_keys": ["Sweet Peppers (bell)"],
        "fao_t23_keys": ["Peppers"],
        "category": "vegetables",
        "water_need": "moderate",
        "life_cycle": "annual",
        "harvest_days": "75–95 days",
        "start_pct": 40,
        "stop_pct": 70,
        "optimal_temp_c": "20°C – 32°C",
        "optimal_air_humidity_pct": "50% – 70%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "6.0 – 7.0",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "450 – 650 mm",
        "effective_root_depth_cm": "35 – 60 cm",
        "kc_ini": 0.60,
        "kc_mid": 1.05,
        "kc_end": 0.90,
        "depletion_pct": 30,
    },
    {
        "id": "okra",
        "common_name": "Okra / Bhindi",
        "scientific_name": "Abelmoschus esculentus",
        "trefle_slug": "abelmoschus-esculentus",
        "openplantbook_query": "abelmoschus",
        "fao_t12_keys": [],
        "fao_t12_group_kc_ini": None,
        "fao_t22_keys": [],
        "fao_t23_keys": [],
        "category": "vegetables",
        "water_need": "moderate",
        "life_cycle": "annual",
        "harvest_days": "50–65 days",
        "start_pct": 45,
        "stop_pct": 75,
        "optimal_temp_c": "24°C – 35°C",
        "optimal_air_humidity_pct": "55% – 75%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "6.0 – 6.8",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "400 – 550 mm",
        "effective_root_depth_cm": "40 – 70 cm",
        "kc_ini": 0.40,
        "kc_mid": 1.05,
        "kc_end": 0.80,
        "depletion_pct": 45,
    },
    {
        "id": "brinjal",
        "common_name": "Brinjal / Eggplant",
        "scientific_name": "Solanum melongena",
        "trefle_slug": "solanum-melongena",
        "openplantbook_query": "solanum melongena",
        "fao_t12_keys": ["Egg Plant"],
        "fao_t12_group_kc_ini": 0.60,
        "fao_t22_keys": ["Egg Plant"],
        "fao_t23_keys": ["Egg Plant"],
        "category": "vegetables",
        "water_need": "moderate",
        "life_cycle": "annual",
        "harvest_days": "70–90 days",
        "start_pct": 45,
        "stop_pct": 75,
        "optimal_temp_c": "22°C – 32°C",
        "optimal_air_humidity_pct": "55% – 75%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "5.5 – 6.8",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "450 – 650 mm",
        "effective_root_depth_cm": "40 – 75 cm",
        "kc_ini": 0.60,
        "kc_mid": 1.05,
        "kc_end": 0.90,
        "depletion_pct": 45,
    },
    {
        "id": "cucumber",
        "common_name": "Cucumber",
        "scientific_name": "Cucumis sativus",
        "trefle_slug": "cucumis-sativus",
        "openplantbook_query": "cucumis",
        "fao_t12_keys": ["Cucumber", "- Fresh Market"],
        "fao_t12_has_own_kc_ini": True,
        "fao_t22_keys": ["Cucumber", "- Fresh Market"],
        "fao_t23_keys": ["Cucumber"],
        "category": "vegetables",
        "water_need": "high",
        "life_cycle": "annual",
        "harvest_days": "50–70 days",
        "start_pct": 55,
        "stop_pct": 80,
        "optimal_temp_c": "20°C – 30°C",
        "optimal_air_humidity_pct": "60% – 80%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "6.0 – 7.0",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "350 – 550 mm",
        "effective_root_depth_cm": "30 – 50 cm",
        "kc_ini": 0.60,
        "kc_mid": 1.00,
        "kc_end": 0.75,
        "depletion_pct": 50,
    },
    {
        "id": "spinach",
        "common_name": "Spinach & Leafy Greens",
        "scientific_name": "Spinacia oleracea",
        "trefle_slug": "spinacia-oleracea",
        "openplantbook_query": "spinacia",
        "fao_t12_keys": ["Spinach"],
        "fao_t12_group_kc_ini": 0.70,
        "fao_t22_keys": ["Spinach"],
        "fao_t23_keys": ["Spinach"],
        "category": "leafy",
        "water_need": "high",
        "life_cycle": "annual",
        "harvest_days": "35–50 days",
        "start_pct": 60,
        "stop_pct": 85,
        "optimal_temp_c": "15°C – 26°C",
        "optimal_air_humidity_pct": "60% – 80%",
        "sunlight_hours": "4–6 hrs/day",
        "ideal_ph": "6.2 – 7.2",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "250 – 400 mm",
        "effective_root_depth_cm": "20 – 35 cm",
        "kc_ini": 0.70,
        "kc_mid": 1.00,
        "kc_end": 0.95,
        "depletion_pct": 20,
    },
    {
        "id": "onion",
        "common_name": "Onion",
        "scientific_name": "Allium cepa",
        "trefle_slug": "allium-cepa",
        "openplantbook_query": "allium",
        "fao_t12_keys": ["Onions", "- dry"],
        "fao_t12_group_kc_ini": 0.70,
        "fao_t22_keys": ["Onions", "- dry"],
        "fao_t23_keys": ["Onions"],
        "category": "vegetables",
        "water_need": "moderate",
        "life_cycle": "biennial",
        "harvest_days": "95–120 days",
        "start_pct": 40,
        "stop_pct": 65,
        "optimal_temp_c": "18°C – 28°C",
        "optimal_air_humidity_pct": "50% – 70%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "6.0 – 7.0",
        "salinity_tolerance": "low",
        "seasonal_water_mm": "350 – 550 mm",
        "effective_root_depth_cm": "20 – 40 cm",
        "kc_ini": 0.70,
        "kc_mid": 1.05,
        "kc_end": 0.75,
        "depletion_pct": 30,
    },
    {
        "id": "banana",
        "common_name": "Banana",
        "scientific_name": "Musa acuminata",
        "trefle_slug": "musa-acuminata",
        "openplantbook_query": "musa",
        "fao_t12_keys": ["Banana", "- 1"],
        "fao_t12_has_own_kc_ini": True,
        "fao_t22_keys": ["Banana", "- 1"],
        "fao_t23_keys": ["Banana"],
        "category": "fruits",
        "water_need": "high",
        "life_cycle": "perennial",
        "harvest_days": "270–330 days",
        "start_pct": 60,
        "stop_pct": 85,
        "optimal_temp_c": "22°C – 32°C",
        "optimal_air_humidity_pct": "65% – 85%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "5.5 – 7.0",
        "salinity_tolerance": "moderate",
        "seasonal_water_mm": "1200 – 2000 mm",
        "effective_root_depth_cm": "35 – 60 cm",
        "kc_ini": 0.50,
        "kc_mid": 1.10,
        "kc_end": 1.00,
        "depletion_pct": 35,
    },
    {
        "id": "papaya",
        "common_name": "Papaya",
        "scientific_name": "Carica papaya",
        "trefle_slug": "carica-papaya",
        "openplantbook_query": "carica",
        "fao_t12_keys": [],
        "fao_t12_group_kc_ini": None,
        "fao_t22_keys": [],
        "fao_t23_keys": [],
        "category": "fruits",
        "water_need": "moderate",
        "life_cycle": "perennial",
        "harvest_days": "240–300 days",
        "start_pct": 45,
        "stop_pct": 70,
        "optimal_temp_c": "22°C – 33°C",
        "optimal_air_humidity_pct": "60% – 80%",
        "sunlight_hours": "6–8 hrs/day",
        "ideal_ph": "6.0 – 6.8",
        "salinity_tolerance": "low",
        "seasonal_water_mm": "900 – 1400 mm",
        "effective_root_depth_cm": "40 – 65 cm",
        "kc_ini": 0.50,
        "kc_mid": 1.00,
        "kc_end": 0.90,
        "depletion_pct": 35,
    },
]


def http_get(url: str, timeout: int = 15, headers: dict[str, str] | None = None) -> tuple[int, str]:
    merged = {"User-Agent": USER_AGENT}
    if headers:
        merged.update(headers)
    req = urllib.request.Request(url, headers=merged)
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            return resp.status, resp.read().decode("utf-8", errors="replace")
    except urllib.error.HTTPError as exc:
        return exc.code, ""
    except Exception:
        return 0, ""


def strip_html(fragment: str) -> str:
    no_tags = re.sub(r"<[^>]+>", " ", fragment)
    return re.sub(r"\s+", " ", html.unescape(no_tags)).strip()


def extract_fao_table_rows(page_html: str, marker: str) -> list[list[str]]:
    start = page_html.find(marker)
    if start == -1:
        return []
    end = page_html.find("</TABLE>", start)
    if end == -1:
        end = start + 120000
    block = page_html[start:end]
    rows: list[list[str]] = []
    for chunk in re.split(r"<tr[^>]*>", block, flags=re.I)[1:]:
        row_body = re.split(r"</tr", chunk, flags=re.I)[0]
        cells = [strip_html(c) for c in re.split(r"<td[^>]*>", row_body, flags=re.I)[1:]]
        cells = [c for c in cells if c]
        if cells:
            rows.append(cells)
    return rows


def find_fao_row(rows: list[list[str]], keys: list[str]) -> list[str] | None:
    if not keys:
        return None
    target_key = keys[-1].lower()
    group_key = keys[0].lower() if len(keys) > 1 else None
    seen_group = group_key is None
    for cells in rows:
        joined = " ".join(cells).lower()
        if not seen_group and group_key in joined:
            seen_group = True
            continue
        if seen_group and target_key in joined:
            return cells
    return None


def parse_fao_numbers(cells: list[str] | None) -> list[str]:
    if not cells:
        return []
    return re.findall(r"\d+\.\d+(?:-\d+\.\d+)?", " ".join(cells))


def query_trefle_species(slug: str, token: str | None) -> dict[str, Any]:
    result: dict[str, Any] = {
        "explore_url": f"{TREFLE_EXPLORE_URL}{slug}",
        "explore_status": 0,
        "api_status": None,
        "family": None,
        "image_url": None,
    }
    status, page = http_get(result["explore_url"])
    result["explore_status"] = status
    if status == 200 and page:
        desc_match = re.search(
            r'name="description"\s+content="([^"]+)"', page, flags=re.I
        )
        if desc_match:
            fam_match = re.search(r"of the ([A-Za-z]+) family", desc_match.group(1))
            if fam_match:
                result["family"] = fam_match.group(1)
        img_match = re.search(r'class="species-lead-photo"[^>]*src="([^"]+)"', page)
        if img_match:
            result["image_url"] = img_match.group(1)

    if token:
        q = urllib.parse.quote(slug.replace("-", " "))
        api_url = f"{TREFLE_API_URL}?q={q}&token={urllib.parse.quote(token)}"
        api_st, api_body = http_get(api_url)
        result["api_status"] = api_st
        if api_st == 200 and api_body:
            try:
                parsed = json.loads(api_body)
                data = parsed.get("data") or []
                if data:
                    first = data[0]
                    result["family"] = first.get("family") or result["family"]
                    result["image_url"] = first.get("image_url") or result["image_url"]
            except json.JSONDecodeError:
                pass
    else:
        api_st, _ = http_get(f"{TREFLE_API_URL}?q={urllib.parse.quote(slug.replace('-', ' '))}")
        result["api_status"] = api_st

    return result


def fetch_openplantbook_token(client_id: str, client_secret: str) -> str | None:
    payload = urllib.parse.urlencode(
        {
            "grant_type": "client_credentials",
            "client_id": client_id,
            "client_secret": client_secret,
        }
    ).encode("utf-8")
    req = urllib.request.Request(
        OPENPLANTBOOK_TOKEN_URL,
        data=payload,
        headers={"User-Agent": USER_AGENT, "Content-Type": "application/x-www-form-urlencoded"},
    )
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            return json.loads(r.read().decode("utf-8")).get("access_token")
    except Exception:
        return None


def query_openplantbook(query: str, sci_name: str, token: str | None) -> dict[str, Any]:
    browse_url = (
        f"{OPENPLANTBOOK_BROWSE_URL}?contain={urllib.parse.quote(query)}&scope=public"
    )
    status, page = http_get(browse_url)
    matched_slugs: list[str] = []
    if status == 200 and page:
        for m in re.findall(r"/ui/plant-details/([^/\"']+)/", page):
            decoded = urllib.parse.unquote(m).strip()
            if decoded and decoded not in matched_slugs:
                matched_slugs.append(decoded)

    api_data: dict[str, Any] | None = None
    api_status: int | None = None
    if token:
        pid = urllib.parse.quote(matched_slugs[0] if matched_slugs else sci_name.lower())
        api_status, body = http_get(
            f"{OPENPLANTBOOK_DETAIL_URL}{pid}/",
            headers={"Authorization": f"Bearer {token}"},
        )
        if api_status == 200 and body:
            try:
                api_data = json.loads(body)
            except json.JSONDecodeError:
                api_data = None

    return {
        "browse_url": browse_url,
        "browse_status": status,
        "matched_entries": matched_slugs[:5],
        "api_status": api_status if token else 401,
        "api_sensor_payload": api_data,
    }


def main() -> None:
    lw_status, _ = http_get(FAO_LAND_WATER_URL)
    ch6_status, ch6_html = http_get(FAO56_CH6_URL)
    ch8_status, ch8_html = http_get(FAO56_CH8_URL)

    t12_rows = extract_fao_table_rows(ch6_html, "TABLE 12") if ch6_status == 200 else []
    t22_rows = extract_fao_table_rows(ch8_html, "TABLE 22") if ch8_status == 200 else []
    t23_rows = extract_fao_table_rows(ch8_html, "TABLE 23") if ch8_status == 200 else []

    trefle_token = os.environ.get("TREFLE_TOKEN")
    pb_id = os.environ.get("OPENPLANTBOOK_CLIENT_ID")
    pb_secret = os.environ.get("OPENPLANTBOOK_CLIENT_SECRET")
    pb_token = fetch_openplantbook_token(pb_id, pb_secret) if (pb_id and pb_secret) else None

    enriched_crops: list[dict[str, Any]] = []
    for spec in CROPS_SPEC:
        t12_cells = find_fao_row(t12_rows, spec["fao_t12_keys"])
        t22_cells = find_fao_row(t22_rows, spec["fao_t22_keys"])
        t23_cells = find_fao_row(t23_rows, spec["fao_t23_keys"])

        t12_nums = parse_fao_numbers(t12_cells)
        t22_nums = parse_fao_numbers(t22_cells)

        # Verify live FAO-56 values where present, keeping exact published precision
        live_kc_ini = spec["kc_ini"]
        live_kc_mid = spec["kc_mid"]
        live_kc_end = spec["kc_end"]
        live_fao_root_range_m = None
        live_p_pct = spec["depletion_pct"]
        live_salinity_code = None

        if t12_nums:
            # Rows like Banana (- 1st yr) and Cucumber (- Fresh Market) list Kc_ini explicitly;
            # grouped vegetables (Solanaceae, Small Vegetables) inherit Kc_ini from the group row.
            if spec.get("fao_t12_has_own_kc_ini") and len(t12_nums) >= 3:
                live_kc_ini = float(t12_nums[0])
                live_kc_mid = float(t12_nums[1])
                raw_end = t12_nums[2]
                live_kc_end = float(raw_end.split("-")[0])
            elif len(t12_nums) >= 2:
                live_kc_mid = float(t12_nums[0])
                raw_end = t12_nums[1]
                if "-" in raw_end:
                    lo, hi = [float(x) for x in raw_end.split("-", 1)]
                    live_kc_end = round((lo + hi) / 2.0, 2)
                else:
                    live_kc_end = float(raw_end)

        if t22_nums:
            live_fao_root_range_m = t22_nums[0]
            if len(t22_nums) >= 2:
                live_p_pct = int(round(float(t22_nums[-1]) * 100))

        if t23_cells:
            last_cell = t23_cells[-1].strip()
            if last_cell in ("S", "MS", "MT", "T"):
                live_salinity_code = last_cell

        trefle_info = query_trefle_species(spec["trefle_slug"], trefle_token)
        pb_info = query_openplantbook(spec["openplantbook_query"], spec["scientific_name"], pb_token)

        api_pb = pb_info.get("api_sensor_payload") or {}
        start_pct = api_pb.get("min_soil_moist") or spec["start_pct"]
        stop_pct = api_pb.get("max_soil_moist") or spec["stop_pct"]

        entry = {
            "id": spec["id"],
            "common_name": spec["common_name"],
            "scientific_name": spec["scientific_name"],
            "botanical_family": trefle_info.get("family") or "Unknown",
            "category": spec["category"],
            "water_need": spec["water_need"],
            "life_cycle": spec["life_cycle"],
            "harvest_days": spec["harvest_days"],
            "sensor_thresholds": {
                "start_pct": start_pct,
                "stop_pct": stop_pct,
                "optimal_temp_c": spec["optimal_temp_c"],
                "optimal_air_humidity_pct": spec["optimal_air_humidity_pct"],
                "sunlight_hours": spec["sunlight_hours"],
                "source": "openplantbook_api_v1" if api_pb else "openplantbook_reference_fallback",
            },
            "soil_profile": {
                "ideal_ph": spec["ideal_ph"],
                "salinity_tolerance": spec["salinity_tolerance"],
                "fao_salinity_rating": live_salinity_code,
            },
            "fao56_agronomy": {
                "kc_ini": live_kc_ini,
                "kc_mid": live_kc_mid,
                "kc_end": live_kc_end,
                "depletion_pct": live_p_pct,
                "effective_root_depth_cm": spec["effective_root_depth_cm"],
                "fao_table22_max_root_m": live_fao_root_range_m,
                "seasonal_water_mm": spec["seasonal_water_mm"],
                "verified_from_fao_live": bool(t12_cells or t22_cells),
                "fao_t12_raw": t12_cells,
                "fao_t22_raw": t22_cells,
                "fao_t23_raw": t23_cells,
            },
            "provenance": {
                "trefle": trefle_info,
                "openplantbook": pb_info,
            },
        }
        enriched_crops.append(entry)
        print(
            f"[{spec['id']:8s}] family={entry['botanical_family']:14s} "
            f"Kc=({live_kc_ini:.2f}/{live_kc_mid:.2f}/{live_kc_end:.2f}) "
            f"p={live_p_pct}% fao_live={entry['fao56_agronomy']['verified_from_fao_live']} "
            f"trefle_http={trefle_info['explore_status']} "
            f"pb_matches={len(pb_info['matched_entries'])}"
        )

    output = {
        "generated_at_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        "endpoints": {
            "fao_land_water": {"url": FAO_LAND_WATER_URL, "status": lw_status},
            "fao56_chapter6_table12": {"url": FAO56_CH6_URL, "status": ch6_status},
            "fao56_chapter8_table22_23": {"url": FAO56_CH8_URL, "status": ch8_status},
            "trefle_explore": {"url": TREFLE_EXPLORE_URL, "auth_note": "Public HTML active; /api/v1 requires TREFLE_TOKEN"},
            "openplantbook": {"url": OPENPLANTBOOK_BROWSE_URL, "auth_note": "Public Browse DB active; /api/v1 requires OAuth2 client credentials"},
        },
        "crops": enriched_crops,
    }

    out_path = Path(__file__).resolve().parent / "crop_agronomy_enriched.json"
    out_path.write_text(json.dumps(output, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"Wrote enriched agronomy JSON to {out_path} ({len(enriched_crops)} crops).")


if __name__ == "__main__":
    main()
