"""Check offline books against the active plates, printed pieces and hardware inventory."""
from argparse import ArgumentParser
from base64 import b64decode
from collections import Counter
import csv
from hashlib import sha256
import json
from pathlib import Path
import re

import fitz
import yaml


ROOT = Path(__file__).resolve().parents[2]


def check(folder, landing):
    book = folder / "assembly"
    data = json.loads((book / "assembly_manifest.json").read_bytes())
    report = json.loads((book / "validation.json").read_bytes())
    layout = yaml.safe_load((folder / "working.yaml").read_bytes())["plate_layout"]
    quantities = dict(base=1, face=1, working_nut=len(layout["nuts"]),
                      joining_nut=len(layout["fasteners"]), screw=len(layout["fasteners"]))
    if layout["magnets"]:
        quantities["magnet"] = len(layout["magnets"])
    assert quantities == {key: item["quantity"] for key, item in data["parts"].items()}, folder
    introduced = Counter()
    for step in data["steps"]:
        introduced.update(step["loose_parts"])
    assert introduced == quantities and sum(introduced.values()) == data["physical_item_count"]
    with (book / "parts.csv").open(encoding="utf-8", newline="") as stream:
        for part, row in zip(data["parts"].values(), csv.DictReader(stream), strict=True):
            assert row["identity"] == part["id"] and int(row["quantity"]) == part["quantity"]
    html = (book / "assembly_instructions.html").read_bytes()
    assert sha256(html).hexdigest() == report["html_sha256"]
    payload = json.loads(re.search(rb'application/json">(.+?)</script>', html).group(1))
    assert payload["start"] == "page-01" and payload["step_count"] == len(data["steps"])
    assert [x["name"] for x in payload["downloads"]] == ["assembly_instructions.pdf", "parts.csv"]
    for item in payload["downloads"]:
        assert b64decode(item["base64"]) == (book / item["name"]).read_bytes()
    assert sha256((book / "assembly_instructions.pdf").read_bytes()).hexdigest() == report["pdf_sha256"]
    with fitz.open(book / "assembly_instructions.pdf") as pdf:
        assert len(pdf) == 8
        for n, (page, slide) in enumerate(zip(pdf, payload["slides"], strict=True), 1):
            assert slide["number"] == n and slide["kind"] == data["book_pages"][n - 1]["kind"]
            assert b64decode(payload["images"][slide["image"]].split(",")[1]) == (book / f"pages/page_{n:02d}.png").read_bytes()
            assert [x["uri"] for x in page.get_links()] == [x["url"] for x in slide["links"]]
    # The workshop hero leads the catalogue. Its guide tables follow the
    # hero, before Details. Each local part still links before its preview.
    part = (folder / "README.md").read_text(encoding="utf-8")
    for top in (landing.split("\n## Details", 1)[0], part.split("![", 1)[0]):
        for ext in ("html", "pdf"):
            assert f"/parts/{folder.name}/assembly/assembly_instructions.{ext})" in top, folder


def browse(folders):
    from playwright.sync_api import sync_playwright
    with sync_playwright() as pw:
        browser = pw.chromium.launch()
        context = browser.new_context(offline=True, accept_downloads=True)
        for n, folder in enumerate(folders):
            book = folder / "assembly"
            page = context.new_page()
            page.set_default_timeout(6000)
            page.set_viewport_size({"width": 390 if n % 2 else 1360, "height": 800})
            page.goto((book / "assembly_instructions.html").as_uri())
            assert page.input_value("#jump") == "page-01"
            page.keyboard.press("ArrowRight")
            page.click("#next")
            assert page.input_value("#jump") == "page-03"
            page.wait_for_function("document.getElementById('page').naturalWidth > 0")
            for label, name in (("Save PDF", "assembly_instructions.pdf"), ("Parts CSV", "parts.csv")):
                with page.expect_download() as download:
                    page.get_by_role("button", name=label).click()
                file = download.value
                assert file.suggested_filename == name and file.path().read_bytes() == (book / name).read_bytes()
                file.delete()
            page.keyboard.press("End")
            assert page.is_disabled("#next")
            page.close()
        browser.close()


def main(browser=False):
    folders = sorted(p.parent for p in (ROOT / "parts").glob("*/working.yaml"))
    assert folders and {p.name for p in folders} == {p.parent.name for p in (ROOT / "config/part_details").glob("*/working.yaml")}
    landing = (ROOT / "README.md").read_text(encoding="utf-8")
    for folder in folders:
        check(folder, landing)
    print(f"Verified {len(folders)} guides, including inventories, downloads, images, links and page order", flush=True)
    if browser:
        browse(folders)
        print(f"Opened {len(folders)} guides offline and compared both downloads in Chromium")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--browser", action="store_true", help="Exercise each guide with Playwright Chromium offline")
    main(**vars(parser.parse_args()))
