"""Audit presentation provenance, published images and relative README links."""
import hashlib
import json
from pathlib import Path
import re
import math
import yaml
from urllib.parse import unquote

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    records = json.loads((ROOT / "presentation/catalogue.json").read_text())["renders"]
    parts = sorted((ROOT / "parts").glob("*/working.yaml"))
    expected = {(p.parent.name, mode) for p in parts for mode in ("true", "3dpr")}
    assert len(records) == len(expected)
    assert {(r["id"], r["variant"]) for r in records} == expected
    worker_hash = sha(ROOT / "presentation/scripts/render_catalogue.py")
    for record in records:
        assert sha(ROOT / record["source"]) == record["source_sha256"], record["source"]
        assert sha(ROOT / record["image"]) == record["image_sha256"], record["image"]
        assert record["renderer_sha256"] == worker_hash
        with Image.open(ROOT / record["image"]) as image:
            assert image.size == (1600, 1000)
            image.verify()
    pages = [ROOT / "README.md", ROOT / "PAUSE_PRINT.md", ROOT / "BUILD_ASSEMBLY.md",
             *ROOT.glob("output/main/README.md"), *ROOT.glob("parts/*/README.md"),
             *ROOT.glob("navigation_oobb/**/README.md")]
    pages.extend([ROOT/"README_AI.md", ROOT/"STRIPS.md", ROOT/"config/part_details/README.md",
                  *ROOT.glob("parts/*/README_AI.md"), *ROOT.glob("parts/*/part_*/README.md")])
    links = 0
    for page in pages:
        content = page.read_text(encoding="utf-8")
        for src in re.findall(r'<img src="([^"]+)"',content):
            assert (page.parent/unquote(src)).is_file(), (page,src)
            links += 1
        for url in re.findall(r'\]\(([^)]+)\)', content):
            if "://" in url or url.startswith("#"):
                continue
            assert (page.parent / unquote(url.split("#")[0])).exists(), (page, url)
            links += 1
    assert "| Part / full OOMP ID |" not in (ROOT / "README.md").read_text()
    for metadata in parts:
        assert "(3dpr_presentation.png)" in (metadata.parent / "README.md").read_text()
    nav_files = [p for p in (ROOT / "navigation_oobb").rglob("*") if p.is_file()]
    assert all(p.name in ("README.md", "oomp_id.txt", "3dpr.stl") for p in nav_files)
    identifiers = list((ROOT / "navigation_oobb").rglob("oomp_id.txt"))
    assert {p.read_text().strip() for p in identifiers} == {p.parent.name for p in parts}
    for identifier in identifiers:
        assert {p.name for p in identifier.parent.iterdir()} == {"README.md", "oomp_id.txt", "3dpr.stl"}
        identity = identifier.read_text(encoding="utf-8").strip()
        assert sha(identifier.parent / "3dpr.stl") == sha(ROOT / "parts" / identity / "3dpr.stl")
    qa = ROOT / "build/presentation/qa"
    qa.mkdir(exist_ok=True)
    metadata_by_id={p.parent.name:yaml.safe_load(p.read_text(encoding="utf-8")) for p in parts}
    # Both variants, ordered in pairs; only derived review thumbnails live here.
    for start in range(0, len(records), 48):
        canvas = Image.new("RGB", (1536, math.ceil(len(records[start:start+48])/6)*186), "white")
        draw = ImageDraw.Draw(canvas)
        for i, record in enumerate(records[start:start + 48]):
            x, y = (i % 6) * 256, (i // 6) * 186
            with Image.open(ROOT / record["image"]) as source:
                canvas.paste(source.resize((256, 160), Image.Resampling.LANCZOS), (x, y))
            part=metadata_by_id[record["id"]]
            label=f"{part['radius_name'].upper()} {part['width']}x{part['height']} {part['variant'].replace('magnet_corner','magnet')} {part['piece']}"
            draw.text((x + 4, y + 160), label, fill="black", font=ImageFont.load_default(size=10))
            draw.text((x + 4, y + 172), record["variant"], fill="black", font=ImageFont.load_default(size=10))
        canvas.save(qa / f"contact-{start // 48 + 1:02}.jpg", quality=90)
    result = dict(parts=len(parts), sheets=len(records), views=len(records) * 3,
                  image_bytes=sum((ROOT / r["image"]).stat().st_size for r in records),
                  readmes=len(pages), local_links=links, source_and_image_hashes=len(records) * 2)
    (qa / "audit.json").write_text(json.dumps(result, indent=2))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
