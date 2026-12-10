"""Generate Markdown navigation and OOMP ID text files from active parts only."""
import os
import json
from pathlib import Path
import re
import tempfile
from urllib.parse import quote

import yaml

START = "<!-- oobb-presentation:start -->"
END = "<!-- oobb-presentation:end -->"
NOTICE = "AI-generated CAD images and instructions. Errors possible."
ORIGIN = ("This is an entirely AI-generated coding project. The source code is largely unreadable "
          "by humans, but usable generated files are included. It is published so others can use their "
          "own AI tools to understand, modify and regenerate the design.")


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


def plate_title(part):
    details = part.get("oobb_details", {})
    if details.get("radius_name") and details.get("variant"):
        size = f"{details['width']} × {details['height']}"
        variant = details["variant"].replace("_", " ")
        return f"{details['radius_name'].upper()} {size} captive-nut plate ({variant})"
    return part.get("name_proper", part.get("name", part["id"]))


def part_page(part, source, page, navigation):
    part_id = part.get("id", source.name)
    title = plate_title(part)
    lines = [f"# {text(title)}", "", NOTICE, "", "## Summary", "",
             "A removable-face OOBB captive-nut plate. The base holds the working nuts and underside M3 fastening nuts; "
             "a separate 3 mm face retains the working nuts. Both pieces are laid out together in each editable OpenSCAD file and printable STL, with a 10 mm gap.",
             "", ORIGIN, ""]
    for name in ("3dpr_presentation.png", "3dpr.png", "initial_generated.png"):
        if (source / name).is_file():
            lines += [f"[![AI-generated CAD preview of {text(title)}]({link(source / name, page)})]({link(source, page)}/)", ""]
            break
    downloads=[]
    for mode,label in (("3dpr","Two-piece STL"),("3dpr_pause","One-piece STL"),("true","Nominal STL")):
        mesh=source/f"{mode}.stl"
        if mesh.exists(): downloads.append(f"[{label}]({link(mesh,page)})")
    scad=source/"3dpr.scad"
    if scad.exists(): downloads.append(f"[OpenSCAD source]({link(scad,page)})")
    if downloads: lines += [" | ".join(downloads), ""]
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
        lines += ["", "The face has a 1.5 mm top edge round and a flat underside.", ""]
        if (source / "3dpr_pause.stl").is_file():
            from plate_layout import layout
            pause = layout(**details, joining=False)
            load = " and magnets" if pause["magnets"] else ""
            lines += [
                f"The one-piece print takes {len(pause['nuts'])} {pause['radius_name'].upper()} nuts. "
                f"Insert the nuts{load} at the pause after {pause['base_depth']} mm. "
                "Use the pause plate in the Bambu Studio project or set that height when slicing the STL.",
                "",
            ]
    taxonomy = [str(part[f"taxonomy_{i}"]) for i in range(1, 16) if part.get(f"taxonomy_{i}")]
    lines += [f"| Taxonomy | {text(' / '.join(taxonomy))} |"]
    metadata = yaml.safe_dump(part, sort_keys=False, allow_unicode=True).rstrip()
    fence = "`" * max(3, max((len(m[0]) + 1 for m in re.finditer(r"`+", metadata)), default=3))
    lines += ["", "<details>", "<summary>Full part details: all working.yaml fields</summary>",
              "", f"{fence}yaml", metadata, fence, "", "</details>", ""]
    if part.get("cad_export_note"):
        lines += [part["cad_export_note"], ""]
    data = part.get("plate_layout", {})
    lines += ["## Parts", "", "Print the combined file once to obtain one base and one face. Nominal and print-adjusted models are alternatives.", ""]
    if data:
        lines += [f"Use {len(data['nuts'])} {part['radius_name'].upper()} working nuts, "
                  f"{len(data['fasteners'])} M3 underside nuts and the same number of M3 countersunk screws. "
                  f"Suggested screw length: {'12' if data['assembly_depth'] == 12 else '10'} mm overall, including the countersunk head; check actual hardware engagement.", ""]
        if data["magnets"]:
            lines += [f"Fit {len(data['magnets'])} magnets, nominal 10 mm diameter x 3 mm deep, from the nut side into the base pockets. The pocket floor is exactly 1 mm above the underside; pockets are 8 mm deep on M6 bases and 5 mm on M3 bases. "
                      "Check polarity before securing them. Pockets use nominal dimensions; trial-fit your magnets.", ""]
    if (source / "reference/working-p1p-original.3mf").is_file():
        lines += [f"[Original P1P print project]({link(source / 'reference', page)}/)", ""]
    if (source / "working_pause_captive.3mf").is_file():
        lines += [f"[Earlier pause-print project]({link(source / 'working_pause_captive.3mf', page)})", ""]
    lines += ["## Assembly", "", "Print both pieces flat with their bottoms on the bed. Seat the working nuts in the base's top hex pockets, "
              "place the face on top, and fasten it into M3 nuts inserted from underneath. "
              "The working nuts sit directly below the face, 3 mm below the assembled top surface. "
              "All nut primitives enable overhang geometry; clear any bridging before assembly. "
              "The 3 mm face has M3 countersunk attachment holes, with 1.7 mm nominal or 1.9 mm print-adjusted head recesses. Laser-cut faces need a separate countersinking operation. Physical print and fit testing remains necessary.", ""]
    manifest=source / "assembly/assembly_manifest.json"
    if manifest.is_file():
        info=json.loads(manifest.read_bytes())
        base=os.environ.get("OOBB_ASSEMBLY_VIEWER_BASE", "").rstrip("/")
        viewer=f"[Hosted assembly viewer]({base}/parts/{quote(part_id,safe='')}/assembly/assembly_instructions.html) · " if base else f"[Offline assembly viewer]({link(source / 'assembly/assembly_instructions.html',page)}) · "
        lines += [viewer+f"[Printable booklet]({link(source / 'assembly/assembly_instructions.pdf',page)})", ""]
        for number,step in enumerate(info['steps'],1):
            thumb=source/'assembly'/'thumbnails'/f'step_{number:02d}.png'
            full=source/'assembly'/'cards'/f'step_{number:02d}.png'
            lines += [f"### {number}. {text(step['action'])}", "", f"[![Assembly step {number}]({link(thumb,page)})]({link(full,page)})", ""]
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
        mesh=source/"3dpr.stl"
        if not mesh.is_file():raise FileNotFoundError(f"Missing production STL: {mesh}")
        pages[relative / "3dpr.stl"] = mesh.read_bytes()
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

    examples = sorted(leaves.values(), key=lambda item: (item[0].name != "oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_pair_9_depth", item[0].name))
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
            preview = source / "3dpr.png"
        if preview.is_file():
            hero = [f"[![AI-generated CAD preview of an OOBB plate]({link(preview, project / 'README.md')})]({link(source, project / 'README.md')}/)", "",
                    f"Representative plate: [{text(plate_title(part))}]({link(source, project / 'README.md')}/).", ""]
            break
    root_lines = [
        "# OOBB captive-nut plates", "",
        "Printable OOBB mounting plates provide reusable M3 or M6 threaded mounting points. "
        "Choose a removable face or a one-piece print that captures nuts during a print pause. "
        "The magnet-corner versions accept 10 x 3 mm magnets.", "",
        ORIGIN, "", NOTICE, "", *hero,
        "## Details", "",
        f"Browse {len(leaves)} designs by size and variant. [OOBB navigation]({discovery_url})", "",
        "Square sizes cover 3x3 and 5x5 through 13x13 OOBB units. The catalogue also includes 15x7. "
        "The outside dimensions are 15 mm per OOBB unit minus 1 mm on each axis. "
        "M3 uses a 7.5 mm hole pitch and a 9 mm assembled thickness. M6 uses a 15 mm pitch and a 12 mm thickness.", "",
        "Run `python action_make_all.py` to rebuild the catalogue. "
        "Run `python working_navigation.py` to refresh the READMEs and navigation.", "",
        "## Parts", "",
        "Each design includes a two-piece STL with the base and countersunk face, a one-piece pause STL, "
        "and an editable Bambu Studio project with a programmed pause. "
        "Larger base and face pairs have separate printer plates where needed.", "",
        "[Build workflow](BUILD_ASSEMBLY.md) | [Pause heights and insertion instructions](PAUSE_PRINT.md)", "",
        "## Assembly", "",
        "Choose a design to see its hardware, printable files and assembly instructions.", "",
    ]
    guides=[]
    for _, (source,part) in sorted(leaves.items(),key=lambda entry:str(entry[0])):
        folder=source/'assembly'
        if not (folder/'assembly_manifest.json').is_file():continue
        identity = part["id"]
        details = part.get("oobb_details", {})
        if details:
            title = (f"{details['radius_name'].upper()} {details['width']} x {details['height']} "
                     f"{details['variant'].replace('_', ' ')}")
        else:
            title = part.get("name_proper", identity)
        base=os.environ.get('OOBB_ASSEMBLY_VIEWER_BASE','').rstrip('/')
        viewer=f"[Hosted viewer]({base}/parts/{quote(identity,safe='')}/assembly/assembly_instructions.html)" if base else f"[Offline viewer]({link(folder/'assembly_instructions.html',project/'README.md')})"
        guides.append(f"| [![{text(title)}]({link(folder/'thumbnail.png',project/'README.md')})]({link(source,project/'README.md')}/) | [{text(title)}]({link(source,project/'README.md')}/) | {viewer} | [PDF]({link(folder/'assembly_instructions.pdf',project/'README.md')}) |")
    if guides:root_lines += ["", "| Preview | Plate | Assembly viewer | Booklet |", "| --- | --- | --- | --- |", *guides, ""]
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
            if isinstance(content,bytes):target.write_bytes(content)
            else:target.write_text(content, encoding="utf-8")
        assert navigation.parent == project and stage.parent == project
        for target, content in canonical_pages.items():
            target.write_text(content, encoding="utf-8")
        navigation.mkdir(exist_ok=True)
        for relative, content in pages.items():
            target = navigation / relative
            # Leave a matching STL in place when a slicer has it open.
            if isinstance(content, bytes) and target.is_file() and target.read_bytes() == content:
                continue
            target.parent.mkdir(parents=True, exist_ok=True)
            os.replace(replacement / relative, target)
            if isinstance(content, bytes) and target.read_bytes() != content:
                raise ValueError(f"Navigation mesh differs: {target}")
        for target in navigation.rglob("*"):
            if target.is_file() and target.relative_to(navigation) not in pages:
                assert target.resolve().is_relative_to(navigation)
                target.unlink()
        for target in sorted((p for p in navigation.rglob("*") if p.is_dir()), key=lambda p: len(p.parts), reverse=True):
            if not any(target.iterdir()):
                assert target.resolve().is_relative_to(navigation)
                target.rmdir()
    main_index=project/'output/main/plates.yaml'
    if main_index.is_file():
        import sys
        sys.path.insert(0,str(project/'components/print_profiles'))
        from print_project_readmes import update_print_links
        update_print_links(project,[*project.glob('parts/*/plates.yaml'),main_index])
    result = {"parts": len(leaves), "navigation_files": len(pages),
              "navigation_bytes": sum(p.stat().st_size for p in navigation.rglob("*") if p.is_file())}
    print(f"Generated OOBB navigation: {result}")
    return result


if __name__ == "__main__":
    generate_navigation()
