"""Generate Markdown navigation and OOMP ID text files from active parts only."""
import os
import filecmp
import shutil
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


def variety_name(value):
    return {"variety_b":"variety B · M6 corners", "magnet_corner":"magnet corners"}.get(value, value.replace("_"," "))


def strip_style(variant):
    return {"basic":"Basic", "magnet_corner":"Magnet ends", "variety_b":"Variety B · M6 end holes"}[variant]


def plate_title(part):
    details = part.get("oobb_details", {})
    if details.get("radius_name") and details.get("variant"):
        size = f"{details['width']} × {details['height']}"
        variant = strip_style(details["variant"]) if details["width"]==1 else variety_name(details["variant"])
        return f"{details['radius_name'].upper()} {size} captive-nut plate ({variant})"
    return part.get("name_proper", part.get("name", part["id"]))


VIEWER_BASE = "https://oomlout.github.io/oomlout_oobb_part_plate_captive_nut_version_5"
RAW_BASE = "https://raw.githubusercontent.com/oomlout/oomlout_oobb_part_plate_captive_nut_version_5/main"


def guide_links(source):
    assembly = source / "assembly"
    for name in ("assembly_instructions.html", "assembly_instructions.pdf", "parts.csv"):
        path = assembly / name
        if not path.is_file() or not path.stat().st_size:
            raise FileNotFoundError(path)
    hosted = os.environ.get("OOBB_ASSEMBLY_VIEWER_BASE", VIEWER_BASE).rstrip("/")
    stem = f"parts/{quote(source.name, safe='')}/assembly/assembly_instructions"
    online = f"[Open guide]({hosted}/{stem}.html)" if hosted else ""
    offline = f"[Offline assembly guide (HTML)]({RAW_BASE}/{stem}.html)"
    pdf = f"[Full assembly guide (PDF)]({RAW_BASE}/{stem}.pdf)"
    return " · ".join(item for item in (online, offline, pdf) if item)


def part_page(part, source, page, navigation):
    part_id = part.get("id", source.name)
    title = plate_title(part)
    lines = [f"# {text(title)}", "", NOTICE, "", "## Summary", "",
             "The base holds working nuts on top and M3 fastening nuts underneath. "
             "A 3 mm face retains the working nuts. The two-piece print layout leaves a 10 mm gap between the base and face.",
             "", ORIGIN, ""]
    if part.get("width")==1 and part.get("variant")=="variety_b":
        lines += ["Leave the plain M6 hole at each end clear for mounting. Fit the flush face screws first.", ""]
    elif part.get("variant") == "variety_b":
        lines += ["Four plain M6 holes pass through both layers at the outer grid corners. "
                  "Use them to bolt the plate down. Leave these positions clear when loading nuts.", ""]
    if (source / "README_AI.md").exists():
        lines += [f"[Source and build notes]({link(source/'README_AI.md',page)})", ""]
    if (source / "assembly/assembly_manifest.json").is_file():
        lines += [guide_links(source), ""]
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
    for filename, label in (("face_laser_flat.dxf","Face DXF"),("3dpr_pause.scad","Pause source")):
        if (source/filename).exists():
            downloads.append(f"[{label}]({link(source/filename,page)})")
    if downloads: lines += [" | ".join(downloads), ""]
    if part.get("stack_copies") and (source/"layered_face.json").exists():
        lines += ["## Alternating PLA and PETG", "",
                  "Open each file as a Bambu Studio project. Keep all volumes together. "
                  "Load the indicated slots and keep the prime tower enabled. Separate the copies after cooling, then install hardware.", "",
                  "| Print | Copies | Material change after (mm) | Total (mm) | Record |",
                  "| --- | --- | --- | --- | --- |"]
        for role,label in (("base","Nut bases"),("face","Top faces")):
            report = source/f"layered_{role}.json"
            stack = json.loads(report.read_bytes())
            changes = ", ".join(map(str, stack["changes_after_mm"]))
            lines.append(f"| [{label} 3MF]({link(source/stack['file'],page)}) | {stack['copies']} | {changes} | "
                         f"{stack['height_mm']} | [Details]({link(report,page)}) |")
        lines += ["", f"PLA starts in slot {stack['slots'][0]}. PETG follows in slot {stack['slots'][1]}. "
                  f"Bed rotation is {stack['angle_deg']}°. Each copy is a complete piece with no insertion pause.", "",
                  f"The [stack base]({link(source/'3dpr_base_bridge.stl',page)}) uses two shallow steps under each working hole "
                  f"to bridge the nut opening below. Keep the [bridge source]({link(source/'3dpr_base_bridge.scad',page)}) "
                  f"beside [the base source]({link(source/'3dpr_base.scad',page)}).", "",
                  f"The [stack face]({link(source/'3dpr_face_stack.stl',page)}) has a square top edge so the next copy "
                  f"has support around the perimeter. Two 0.2 mm steps under each M3 screw hole bridge the countersink "
                  f"on the face below. The opening changes from a slot to a square to a round through-hole. "
                  f"The [regular face]({link(source/'3dpr_face.stl',page)}) keeps its rounded top edge.", ""]
    lines += ["## Details", "", f"**Full OOMP ID** `{part_id}`", "",
              f"[Part folder]({link(source, page)}/) · "
              f"[OOBB navigation]({link(navigation, page)}/)", "",
              "`3dpr` includes printing allowances. Use `true` for nominal geometry.", "",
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
                ("Plain M6 end holes" if part.get("width")==1 else "Plain M6 corner holes", len(data.get("mounts", []))),
                ("10 x 3 mm magnets", len(data["magnets"])), ("Omitted grid positions", len(data["omitted"]))):
            lines.append(f"| {label} | {value} |")
        lines.append(f"| Taxonomy | {text(' / '.join(str(part[f'taxonomy_{i}']) for i in range(1,16) if part.get(f'taxonomy_{i}')))} |")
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
    metadata = yaml.safe_dump(part, sort_keys=False, allow_unicode=True).rstrip()
    fence = "`" * max(3, max((len(m[0]) + 1 for m in re.finditer(r"`+", metadata)), default=3))
    lines += ["", "<details>", "<summary>Full part details: all working.yaml fields</summary>",
              "", f"{fence}yaml", metadata, fence, "", "</details>", ""]
    if part.get("cad_export_note"):
        lines += [part["cad_export_note"], ""]
    data = part.get("plate_layout", {})
    lines += ["## Parts", "", "Print the combined file once to obtain one base and one face. Nominal and print-adjusted models are alternatives.", ""]
    piece_codes = {}
    if (source/"pieces.json").exists():
        lines += ["| Piece | Name | P1S plate | Label | Print files |","| --- | --- | --- | --- | --- |"]
        for row in json.loads((source/"pieces.json").read_bytes()):
            url = link(source/row["folder"],page)+"/"
            code = row["links"]["a"]
            label = f"[{code.removeprefix('https://')}]({code})"
            piece_codes[row["role"]] = f"[{row['name']}]({url}) · {label}"
            lines.append(f'| [<img src="{url}3dpr.png" width="100" alt="{row["name"]}">]({url}) '
                         f'| [{row["name"]}]({url}) | {row["plate"]} | {label} | '
                         f'[STL]({url}3dpr.stl) · [SCAD]({url}3dpr.scad) |')
        lines.append("")
    if data:
        lines += [f"Use {len(data['nuts'])} {part['radius_name'].upper()} working nuts, "
                  f"{len(data['fasteners'])} M3 underside nuts and the same number of M3 countersunk screws. "
                  f"Use {'12' if data['assembly_depth'] == 12 else '10'} mm screws measured over the head. Check engagement with your hardware.", ""]
        if data["assembly_depth"] == 9:
            lines += ["A 10 mm screw can project about 1 mm below this 9 mm plate. Allow clearance beneath the base.", ""]
        if data["magnets"]:
            lines += [f"Fit {len(data['magnets'])} magnets, nominal 10 mm diameter x 3 mm deep, from the nut side into the base pockets. The pocket floor is exactly 1 mm above the underside. Pockets are 8 mm deep on M6 bases and 5 mm on M3 bases. "
                      "Check polarity before securing them. Trial-fit your magnets in the nominal pockets.", ""]
    if navigation in page.parents and (source/"plates.yaml").is_file():
        lines += [f"[Bambu Studio project]({link(source/'working.3mf',page)}) · "
                  f"[Plate details]({link(source/'plates.yaml',page)})", ""]
    if (source / "reference/working-p1p-original.3mf").is_file():
        lines += [f"[Original P1P print project]({link(source / 'reference', page)}/)", ""]
    if (source / "working_pause_captive.3mf").is_file():
        lines += [f"[Earlier pause-print project]({link(source / 'working_pause_captive.3mf', page)})", ""]
    lines += ["## Assembly", "", "Print both pieces flat with their bottoms on the bed. Seat the working nuts in the base's top hex pockets, "
              "place the face on top, and fasten it into M3 nuts inserted from underneath. "
              "The working nuts sit directly below the face, 3 mm below the assembled top surface. "
              "Clear any bridging from the nut pockets before assembly. "
              "The 3 mm face has M3 countersunk attachment holes, with 1.7 mm nominal or 1.9 mm print-adjusted head recesses. Laser-cut faces need a separate countersinking operation. Physical print and fit testing remains necessary.", ""]
    manifest=source / "assembly/assembly_manifest.json"
    if manifest.is_file():
        info=json.loads(manifest.read_bytes())
        lines += [guide_links(source) + f" · [Parts CSV]({link(source / 'assembly/parts.csv', page)})", ""]
        for number,step in enumerate(info['steps'],1):
            thumb=source/'assembly'/'thumbnails'/f'step_{number:02d}.png'
            full=source/'assembly'/'cards'/f'step_{number:02d}.png'
            lines += [f"### {number}. {text(step['action'])}", ""]
            for role in step.get("loose_parts", {}):
                if role in piece_codes:
                    lines += [piece_codes[role], ""]
            lines += [f"[![Assembly step {number}]({link(thumb,page)})]({link(full,page)})", ""]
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
        pages[relative / "3dpr.stl"] = mesh
        canonical = source / "README.md"
        canonical_pages[canonical] = generated_markdown(canonical, part_page(part, source, canonical, navigation))
    for relative in sorted(directories, key=str):
        if relative in leaves:
            continue
        page = navigation / relative / "README.md"
        title = "OOBB navigation" if relative == Path(".") else relative.name.replace("_", " ")
        if relative.name.startswith("captive_nut_"):
            _, _, radius, variant = relative.name.split("_",3)
            title = f"{radius.upper()} captive-nut plates · {variety_name(variant)}"
        elif relative.name=="plate":
            title = "Choose a nut grid and corner style"
        lines = [f"# {title}", "", f"[Canonical parts]({link(source_root, page)}/)", ""]
        if relative != Path("."):
            lines += ["[Parent category](../)", ""]
        if relative.name=="plate":
            lines += ["M3 working nuts sit 7.5 mm apart. M6 working nuts sit 15 mm apart. "
                      "Variety B leaves a plain M6 bolt hole at each corner, or one at each end of a strip.", ""]
        for child in sorted((p for p in directories if p != Path(".") and p.parent == relative), key=category_order):
            # Keep full taxonomy paths on disk, skip single-choice chains when browsing.
            choice = child
            while choice not in leaves:
                options = [p for p in directories if p != Path(".") and p.parent == choice]
                if len(options) != 1:
                    break
                choice = options[0]
            if choice in leaves:
                target, record = leaves[choice]
                label = plate_title(record)
            else:
                target = navigation / choice
                label = child.name.replace("captive_nut_m3_", "M3 · ").replace("captive_nut_m6_", "M6 · ")
                label = label.replace("variety_b","variety B · M6 corners").replace("_"," ")
                if child.name=="1_width":
                    label = "One-wide strips"
            lines.append(f"- [{text(label)}]({link(target, page)}/)")
        if not leaves:
            lines.append("No active parts have been generated.")
        pages[relative / "README.md"] = "\n".join(lines) + "\n"

    examples = sorted(leaves.values(), key=lambda item: (not item[1].get("main_scene"), item[0].name))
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
                    f"See the [{text(plate_title(part))}]({link(source, project / 'README.md')}/) shown in the workshop scene.", ""]
            break
    from presentation.scripts.working_image_main import main_image_markdown
    scene = main_image_markdown(root=project,alt="Two teal strips hold a brass tube beside five alternating PLA and PETG nut bases")
    lead = []
    if scene and not (project/"working_ai.yaml").exists():
        lead = [scene, "", "The [Blender scene](source_file/image_main/working.blend) shows two 1 × 9 strips anchored through their M6 end holes. "
                "The clamps, tube and bench are illustrative.", ""]
    if (project/"README_AI.md").exists():
        lead += ["[Source and build notes](README_AI.md) · [Helper gallery](helper/)", ""]
    root_lines = [
        "# OOBB captive-nut plates", "",
        "Printable OOBB mounting plates provide reusable M3 or M6 threaded mounting points. "
        "Choose a removable face or a one-piece print that captures nuts during a print pause. "
        "The design uses the [OOBB grid by oomlout](https://github.com/oomlout/oomlout_oobb_version_5).", "",
        *lead, ORIGIN, "", NOTICE, "",
        "## Details", "",
        f"Browse {len(leaves)} designs by size and variant. [OOBB navigation]({discovery_url})", "",
        "Choose **basic** for the regular grid, **magnet corners** for 10 × 3 mm magnets, "
        "or **variety B** for plain M6 mounting holes. One-wide strips have two ends. Wider plates have four corners.", "",
        "Square sizes cover 3x3 and 5x5 through 13x13 OOBB units. The catalogue also includes 15x7. "
        "The outside dimensions are 15 mm per OOBB unit minus 1 mm on each axis. "
        "M3 uses a 7.5 mm hole pitch and a 9 mm assembled thickness. M6 uses a 15 mm pitch and a 12 mm thickness.", "",
        "Run `python action_make_all.py` to rebuild the catalogue. "
        "Run `python action_generate_readmes.py` to refresh the READMEs and navigation.", "",
        "## Parts", "", *hero,
        "Each design includes a two-piece STL with the base and countersunk face, a one-piece pause STL, "
        "and an editable Bambu Studio project with a programmed pause. "
        "Larger base and face pairs have separate printer plates where needed.", "",
        "[Build workflow](BUILD_ASSEMBLY.md) | [Pause heights and insertion instructions](PAUSE_PRINT.md)", "",
        "## Assembly", "",
        "Choose a design to see its hardware, printable files and assembly instructions.", "",
    ]
    if any(part.get("width")==1 for _,part in leaves.values()):
        root_lines.insert(root_lines.index("## Parts"), "[One-wide strips and five-high PLA/PETG projects](STRIPS.md) cover 1×3 through 1×23. Choose separate files for nut bases and faces.\n")
    guides = {}
    for _, (source,part) in sorted(leaves.items(),key=lambda entry:category_order(Path(entry[1][0].name))):
        folder=source/'assembly'
        if not (folder/'assembly_manifest.json').is_file():continue
        identity = part["id"]
        details = part.get("oobb_details", {})
        if details:
            style = strip_style(details["variant"]) if details["width"]==1 else variety_name(details["variant"])
            title = f"{details['radius_name'].upper()} {details['width']} x {details['height']} {style}"
        else:
            title = part.get("name_proper", identity)
        family = f"{details['radius_name'].upper()} · {variety_name(details['variant'])}" if details else "Other"
        row = f"| [{text(title)}]({link(source, project/'README.md')}/) | {guide_links(source)} |"
        guides.setdefault(family, []).append(row)
    if (project/"output/main/plates.yaml").is_file():
        root_lines.insert(root_lines.index("## Assembly"), "## 3D Print\n")
    if guides:
        guide_index = ["**Two-piece assembly guides** · Choose a nut size and corner style. "
                       "Save the HTML to use the guide, PDF and parts list offline.", ""]
        for family, rows in guides.items():
            guide_index.extend([f"<details><summary>{family} ({len(rows)} sizes)</summary>", "",
                                "| Plate | Assembly files |", "| --- | --- |", *rows, "", "</details>", ""])
        root_lines[4:4] = guide_index
        root_lines[-2] = ("For the removable face, open a size table in the two-piece assembly guides. "
                          "For the one-piece option, follow the [pause instructions](PAUSE_PRINT.md).")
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
            if isinstance(content, Path):
                # Stage only changed meshes. The full catalogue is hundreds of megabytes.
                existing = navigation / relative
                if not existing.is_file() or not filecmp.cmp(content, existing, shallow=False):
                    shutil.copyfile(content, target)
            else:
                target.write_text(content, encoding="utf-8")
        assert navigation.parent == project and stage.parent == project
        for target, content in canonical_pages.items():
            target.write_text(content, encoding="utf-8")
        navigation.mkdir(exist_ok=True)
        for relative, content in pages.items():
            target = navigation / relative
            # Leave a matching STL in place when a slicer has it open.
            if isinstance(content, Path) and not (replacement / relative).exists():
                continue
            target.parent.mkdir(parents=True, exist_ok=True)
            os.replace(replacement / relative, target)
            if isinstance(content, Path) and not filecmp.cmp(content, target, shallow=False):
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
