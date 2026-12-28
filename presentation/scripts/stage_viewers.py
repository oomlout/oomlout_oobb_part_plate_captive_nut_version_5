"""Stage lightweight Pages viewers while preserving the standalone offline books."""
from argparse import ArgumentParser
from base64 import b64decode
from html import escape
import json
import os
from pathlib import Path
import subprocess
from urllib.parse import quote


def online_copy(source, raw_root):
    html = source.read_text(encoding="utf8")
    marker = '<script id="viewer-data" type="application/json">'
    start = html.index(marker) + len(marker)
    end = html.index("</script>", start)
    data = json.loads(html[start:end])
    pdf, = [f for f in data["downloads"] if f["name"] == "assembly_instructions.pdf"]
    path = source.with_name(pdf["name"])
    if b64decode(pdf.pop("base64"), validate=True) != path.read_bytes():
        raise ValueError(f"Rebuild the offline copy for {source}")
    pdf["url"] = raw_root + "/" + quote(path.as_posix())
    pdf["label"] = "Open PDF"
    # Only the hosted PDF comes from the matching Git revision. Keep the CSV
    # and page images in the book, including the original offline handlers.
    hook = "button.onclick=()=>{"
    tail = html[end:]
    if tail.count(hook) != 1:
        raise ValueError(f"Check the viewer download handler in {source}")
    tail = tail.replace(hook, hook + """
        if(file.url){window.open(file.url, '_blank', 'noopener,noreferrer');return;}""")
    return html[:start] + json.dumps(data, separators=(",", ":")).replace("<", r"\u003c") + tail


def main(site):
    repository = os.environ.get("GITHUB_REPOSITORY", "oomlout/oomlout_oobb_part_plate_captive_nut_version_5")
    revision = os.environ.get("GITHUB_SHA") or subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    raw_root = f"https://raw.githubusercontent.com/{repository}/{revision}"
    paths = subprocess.check_output(["git", "ls-files", "-z", "parts/*/assembly/assembly_instructions.html",
                                     "output/*/assembly/assembly_instructions.html"]).decode().split("\0")
    viewers = [Path(name) for name in paths if name and len(Path(name).parts) == 4]
    if not viewers:
        raise ValueError("No assembly viewers to publish")
    links = []
    for source in viewers:
        if source.is_symlink() or not source.is_file():
            raise ValueError(source)
        target = site / source
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(online_copy(source, raw_root), encoding="utf8")
        links.append(f'<li><a href="{escape(source.as_posix())}">{escape(source.parts[1])}</a></li>')
    index = '<!doctype html><meta charset="utf-8"><title>Assembly viewers</title><h1>Assembly viewers</h1>'
    (site/"index.html").write_text(index + "<ul>" + "".join(links) + "</ul>", encoding="utf8")
    size = sum(f.stat().st_size for f in site.rglob("*") if f.is_file())
    print(f"Staged {len(viewers)} viewers in {size / 1e6:.1f} MB")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("site", type=Path)
    main(**vars(parser.parse_args()))
