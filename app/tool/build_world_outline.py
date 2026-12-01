"""One-off: build app/assets/maps/world_110m.json from Natural Earth 110m land (public domain).

Usage: python tool/build_world_outline.py
"""
import json
import urllib.request
from pathlib import Path

SRC = "https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson/ne_110m_land.geojson"
OUT = Path(__file__).resolve().parent.parent / "assets" / "maps" / "world_110m.json"


def rings(geometry):
    if geometry["type"] == "Polygon":
        yield geometry["coordinates"][0]
    elif geometry["type"] == "MultiPolygon":
        for poly in geometry["coordinates"]:
            yield poly[0]


def main():
    with urllib.request.urlopen(SRC, timeout=30) as r:
        data = json.load(r)
    polygons = []
    for feature in data["features"]:
        for ring in rings(feature["geometry"]):
            pts = []
            for lng, lat in ring:
                p = [round(lng, 1), round(lat, 1)]
                if not pts or pts[-1] != p:
                    pts.append(p)
            if len(pts) >= 4:
                polygons.append(pts)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps({"polygons": polygons}, separators=(",", ":")))
    print(f"wrote {OUT} ({OUT.stat().st_size // 1024} KB, {len(polygons)} polygons)")


if __name__ == "__main__":
    main()
