"""Generate Markdown navigation and OOMP ID text files from active parts only."""
import os
from pathlib import Path
import re
import tempfile
from urllib.parse import quote

import yaml

START = "<!-- oobb-presentation:start -->"
END = "<!-- oobb-presentation:end -->"
NOTICE = "AI-generated images and instructions. Errors possible."
ORIGIN = ("This is an entirely AI-generated coding project. The generated outputs are included and usually work, "
          "but the main purpose of publishing it is to give others a starting point for modifying the project with their own AI tools.")


def generated_markdown(path, body):
    block = START + "\n" + body.rstrip() + "\n" + END
    old = path.read_text(encoding="utf-8") if path.exists() else ""
    if START in old or END in old:
        if old.count(START) != 1 or old.count(END) != 1 or old.index(START) > old.index(END):
            raise ValueError(f"Malformed README generation markers: {path}")
        return old[:old.index(START)] + block + old[old.index(END) + len(END):]
    return block + "\n" + ("\n" + old if old else "")


def link(target, page):
    return quote(os.path.relpath(target, page.parent).replace("\\", "/"), safe="/.-_")


def text(value):
    return str(value).replace("|", "\\|").replace("\n", " ")


def segment(value):
    if isinstance(value, list):
        value = "_".join(map(str, value))
    value = str(value)
    if value in (".", "..") or re.search(r'[<>:"/\\|?*\x00-\x1f]', value) or value.endswith((".", " ")):
        raise ValueError(f"Unsafe navigation category: {value!r}")
    return value.replace(".", "d")


def is_link(path):
    return path.is_symlink() or (hasattr(path, "is_junction") and path.is_junction())


def category_order(path):
    return [int(value) if value.isdigit() else value for value in re.split(r"(\d+)", path.name)]


def part_page(part, source, page, navigation):
    part_id = part.get("id", source.name)
    title = part.get("name_proper", part.get("name", part_id))
    lines = [f"# {text(title)}", "", NOTICE, "", "## Summary", "",
             "A removable-face OOBB captive-nut plate. The base holds the working nuts and underside M3 fastening nuts; "
             "a separate 3 mm face retains the working nuts. Each piece is supplied as editable CAD and a printable mesh.",
             "", ORIGIN, ""]
    for name in ("3dpr_presentation.png", "3dpr_solidcraft.png", "3dpr.png", "true_solidcraft.png", "initial_generated.png"):
        if (source / name).is_file():
            lines += [f"![AI-generated CAD preview of {text(title)}]({link(source / name, page)})", ""]
            break
    lines += ["## Details", "", f"**Full OOMP ID:** `{part_id}`", "",
              f"[Part folder]({link(source, page)}/) · "
              f"[OOBB navigation]({link(navigation, page)}/)", "",
              "`3dpr` includes printing allowances; `true` is nominal geometry.", "",
              "| Field | Value |", "| --- | --- |"]
    details = part.get("oobb_details") or {}
    for key in ("item_specific", "width", "height", "depth"):
        value = part.get(key, details.get(key))
        if value is not None:
            label = {"item_specific": "Variant", "width": "Width (OOBB units)",
                     "height": "Height (OOBB units)", "depth": "Depth (mm)"}[key]
            lines.append(f"| {label} | {text(value)} |")
    if part.get("plate_layout"):
        data = part["plate_layout"]
        for label, value in (("Piece", part["piece"]), ("Nut size", part["radius_name"]),
                ("Outside dimensions (mm)", f"{data['width_mm']} x {data['height_mm']}"),
                ("Assembled thickness (mm)", data["assembly_depth"]),
                ("Base + face (mm)", f"{data['base_depth']} + {data['face_depth']}"),
                ("Working hole pitch (mm)", data["pitch"]),
                ("Working nuts", len(data["nuts"])), ("M3 face fasteners", len(data["fasteners"])),
                ("10 x 3 mm magnets", len(data["magnets"])), ("Omitted grid positions", len(data["omitted"]))):
            lines.append(f"| {label} | {value} |")
        other = source.parent / part["matching_part"]
        lines += ["", f"[Matching {('face' if part['piece'] == 'base' else 'base')}]({link(other, page)}/)", ""]
    taxonomy = [str(part[f"taxonomy_{i}"]) for i in range(1, 16) if part.get(f"taxonomy_{i}")]
    lines += [f"| Taxonomy | {text(' / '.join(taxonomy))} |"]
    metadata = yaml.safe_dump(part, sort_keys=False, allow_unicode=True).rstrip()
    fence = "`" * max(3, max((len(m[0]) + 1 for m in re.finditer(r"`+", metadata)), default=3))
    lines += ["", "<details>", "<summary>Full part details: all working.yaml fields</summary>",
              "", f"{fence}yaml", metadata, fence, "", "</details>", ""]
    data = part.get("plate_layout", {})
    lines += ["## Parts", "", "Print one base and its matching face. Nominal and print-adjusted models are alternatives.", ""]
    if data:
        lines += [f"Use {len(data['nuts'])} {part['radius_name'].upper()} working nuts, "
                  f"{len(data['fasteners'])} M3 underside nuts and the same number of M3 countersunk screws. "
                  f"Suggested screw length: {'12' if data['assembly_depth'] == 12 else '10'} mm overall, including the countersunk head; check actual hardware engagement.", ""]
        if data["magnets"]:
            lines += [f"Fit {len(data['magnets'])} magnets, nominal 10 mm diameter x 3 mm deep, into the underside pockets. "
                      "Check polarity before securing them. Pockets use nominal dimensions; trial-fit your magnets.", ""]
    lines += ["## Assembly", "", "Print both pieces flat with their bottoms on the bed. Seat the working nuts in the base's top hex pockets, "
              "place the face on top, and fasten it into M3 nuts inserted from underneath. "
              "The working nuts sit directly below the face, 3 mm below the assembled top surface. "
              "All nut primitives enable overhang geometry; clear any bridging before assembly. "
              "The 3 mm face has M3 countersunk attachment holes, with 1.7 mm nominal or 1.9 mm print-adjusted head recesses. Laser-cut faces need a separate countersinking operation. Physical print and fit testing remains necessary.", ""]
    return "\n".join(lines)


def generate_navigation(folder="parts", sort=None):
    source_root = Path(folder).absolute()
    if not source_root.is_dir() or is_link(source_root):
        raise ValueError(f"Expected an ordinary parts directory: {source_root}")
    source_root = source_root.resolve()
    project = source_root.parent
    navigation = project / "navigation_oobb"
    if source_root == navigation or is_link(navigation):
        raise ValueError("Navigation must be a separate, ordinary project directory")
    # This namespace is generated in full. Never follow a link during replacement.
    if navigation.exists() and any(is_link(p) for p in navigation.rglob("*")):
        raise ValueError("Refusing to replace navigation containing filesystem links")
    sort = list(sort) if sort is not None else [f"taxonomy_{i}" for i in range(1, 16)]
    leaves = {}
    for source in sorted(source_root.iterdir()):
        if not source.is_dir() or is_link(source) or not (source / "working.yaml").is_file():
            continue
        part = yaml.safe_load((source / "working.yaml").read_text(encoding="utf-8"))
        if not isinstance(part, dict):
            raise ValueError(f"Invalid part metadata: {source}")
        part_id = part.get("id", source.name)
        if part_id != source.name:
            raise ValueError(f"OOMP ID does not match its folder: {source}")
        pieces = []
        for key in sort:
            value = part.get(key, (part.get("kwargs") or {}).get(key, (part.get("oobb_details") or {}).get(key)))
            if value is not None and value not in ("", "default"):
                pieces.append(segment(value if key.startswith("taxonomy_") else f"{key}_{value}"))
        relative = Path(*pieces) if pieces else Path(part_id)
        if relative in leaves:
            raise ValueError(f"Two parts share a navigation path: {relative}")
        leaves[relative] = (source, part)
    if any(a != b and a in b.parents for a in leaves for b in leaves):
        raise ValueError("A part navigation path cannot also be a category")

    pages = {}
    canonical_pages = {}
    directories = {Path(".")}
    for relative, (source, part) in leaves.items():
        directories.add(relative)
        directories.update(relative.parents)
        pages[relative / "README.md"] = part_page(part, source, navigation / relative / "README.md", navigation)
        pages[relative / "oomp_id.txt"] = part.get("id", source.name) + "\n"
        canonical = source / "README.md"
        canonical_pages[canonical] = generated_markdown(canonical, part_page(part, source, canonical, navigation))
    for relative in sorted(directories, key=str):
        if relative in leaves:
            continue
        page = navigation / relative / "README.md"
        title = "OOBB navigation" if relative == Path(".") else relative.name.replace("_", " ")
        lines = [f"# {title}", "", f"[Canonical parts]({link(source_root, page)}/)", ""]
        if relative != Path("."):
            lines += ["[Parent category](../)", ""]
        for child in sorted((p for p in directories if p != Path(".") and p.parent == relative), key=category_order):
            target = leaves[child][0] if child in leaves else navigation / child
            lines.append(f"- [{text(child.name)}]({link(target, page)}/)")
        if not leaves:
            lines.append("No active parts have been generated.")
        pages[relative / "README.md"] = "\n".join(lines) + "\n"

    examples = sorted(leaves.values(), key=lambda item: (item[0].name != "oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_base_9_depth", item[0].name))
    discovery = Path(".")
    while discovery not in leaves:
        children = [p for p in directories if p != Path(".") and p.parent == discovery]
        if len(children) != 1:
            break
        discovery = children[0]
    discovery_target = leaves[discovery][0] if discovery in leaves else navigation / discovery
    discovery_url = link(discovery_target, project / "README.md") + "/"
    hero = []
    for source, part in examples:
        preview = source / "3dpr_presentation.png"
        if not preview.is_file():
            preview = source / "3dpr_solidcraft.png"
        if preview.is_file():
            hero = [f"![AI-generated CAD preview of an OOBB plate]({link(preview, project / 'README.md')})", "",
                    f"Representative plate: [{text(source.name)}]({link(source, project / 'README.md')}/).", ""]
            break
    root_lines = ["# OOBB captive-nut plates", "", NOTICE, "", "## Summary", "",
                  "Parametric two-piece OOBB plates with captive M6 or M3 nuts and removable faces. "
                  "This repository includes editable SolidCraft and OpenSCAD sources, print-adjusted STL files and laser-cut outlines.",
                  "", ORIGIN, "", *hero, "## Details", "",
                  f"The current generated catalogue contains **{len(leaves)} {'part' if len(leaves) == 1 else 'parts'}**. "
                  f"[Browse OOBB navigation by size]({discovery_url}).", "",
                  "Run `python action_make_all.py` to rebuild the configured selection. "
                  "Run `python working_navigation.py` to refresh only documentation and navigation.", "",
                  "OpenSCAD STL export is disabled in make-all; printable meshes come from SolidCraft. "
                  "Navigation contains Markdown and OOMP ID text files linking to the canonical files in `parts`.", "",
                  "Run `python render_plates.py` to refresh the studio renders and documentation. "
                  "Unchanged meshes reuse their existing renders."]
    root_lines += ["", "Eight one-line definitions in `working_oomp_populate.py` expand to sixteen base/face parts. "
                   "Sizes 3x3 and 10x10 are 44x44 mm and 149x149 mm, including the M3 half-grid version. "
                   "M6 uses a 15 mm grid and a 9+3 mm assembly; M3 uses a 7.5 mm grid and a 6+3 mm assembly. "
                   "Working nut tops are 3 mm below the assembled face. All nuts enable OOBB overhang geometry.", "",
                   "Face fasteners are spaced equally around the perimeter with gaps no greater than 75 mm (five OOBB units). "
                   "M6 fasteners sit between the outer grid rows, avoiding the working nuts. "
                   "M3 fasteners replace working-nut positions and receive their nuts from underneath. On the 3x3 M3 magnet variant, the retaining rectangle moves one half-grid step inward to leave the actual corners for magnets.", "",
                   "`basic` retains the full working grid except M3 fastening positions. `magnet_corner` packs nominal "
                   "10x3 mm underside pockets into 22 mm corner zones, using the largest symmetric subset of a two-row layout. "
                   "There is at least 1 mm between pockets, neighbouring features and the outline. Conflicting working holes "
                   "and nuts are omitted from both pieces. M6 has four magnets in either size; M3 has four at 3x3 and twelve at 10x10. "
                   "This is a deterministic corner packing, not a claim of globally optimal circle packing.", "", "## Parts", "",
                   "Choose a matching base and face. Each part page lists working nuts, M3 assembly hardware and magnets, "
                   "links its partner and includes complete coordinates in the metadata.", "", "## Assembly", "",
                   "Seat working nuts from above, cover with the 3 mm face and secure with M3 countersunk screws into underside nuts. "
                   "Use nominal 12 mm M3 screws for M6 assemblies or 10 mm for M3 assemblies; the latter protrude about 1 mm underneath. Check actual engagement. "
                   "Insert magnets from below and verify polarity before securing them. Trial-print a small pair to confirm fit.", ""]
    canonical_pages[project / "README.md"] = generated_markdown(project / "README.md", "\n".join(root_lines))

    # Stage all pages, then synchronize in place: Windows can keep the root
    # directory open in Explorer, which prevents renaming the entire tree.
    with tempfile.TemporaryDirectory(prefix=".navigation-stage-", dir=project) as temporary:
        stage = Path(temporary).resolve()
        replacement = stage / "navigation_oobb"
        replacement.mkdir()
        for relative, content in pages.items():
            target = replacement / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(content, encoding="utf-8")
        assert navigation.parent == project and stage.parent == project
        for target, content in canonical_pages.items():
            target.write_text(content, encoding="utf-8")
        navigation.mkdir(exist_ok=True)
        for relative in pages:
            target = navigation / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            os.replace(replacement / relative, target)
        for target in navigation.rglob("*"):
            if target.is_file() and target.relative_to(navigation) not in pages:
                assert target.resolve().is_relative_to(navigation)
                target.unlink()
        for target in sorted((p for p in navigation.rglob("*") if p.is_dir()), key=lambda p: len(p.parts), reverse=True):
            if not any(target.iterdir()):
                assert target.resolve().is_relative_to(navigation)
                target.rmdir()
    result = {"parts": len(leaves), "navigation_files": len(pages),
              "navigation_bytes": sum(p.stat().st_size for p in navigation.rglob("*") if p.is_file())}
    print(f"Generated OOBB navigation: {result}")
    return result


if __name__ == "__main__":
    generate_navigation()
