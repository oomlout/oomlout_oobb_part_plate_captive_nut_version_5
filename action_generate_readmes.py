"""Rebuild the public catalogue, project_base notes and helper references without CAD."""
from pathlib import Path
import yaml
from helper._framework.documentation import generate_documentation
from working_navigation import generate_navigation, plate_title, strip_style

ROOT = Path(__file__).resolve().parent
START = "<!-- oomp:readme:start -->"
END = "<!-- oomp:readme:end -->"


def update(path, body):
    prior = path.read_text(encoding="utf-8") if path.exists() else ""
    block = f"{START}\n{body.strip()}\n{END}"
    if START in prior or END in prior:
        if prior.count(START) != 1 or prior.count(END) != 1 or prior.index(END) < prior.index(START):
            raise ValueError(f"Check README markers in {path}")
        text = prior.split(START)[0] + block + prior.split(END)[1]
    else:
        text = (prior.rstrip() + "\n\n" if prior else "") + block + "\n"
    if text != prior:
        path.write_text(text,encoding="utf-8")


def strip_index(root, strips):
    if not strips:
        return
    lines = ["# One-wide captive-nut strips", "", "[All designs](README.md) · [Build instructions](BUILD_ASSEMBLY.md)", "",
             "Each strip is 14 mm wide. Pick a grid and an end style below. The design link includes the standard print, "
             "the one-piece pause print, hardware counts and assembly guide.", "",
             "The two stack projects make five bases or five faces. Load teal PLA in slot 2 and black PETG in slot 4. "
             "Each stack alternates PLA, PETG, PLA, PETG, PLA. Keep the object together in Bambu Studio and leave the prime tower on. "
             "Let the stack cool, separate the copies and check the holes before fitting nuts and face screws.", "",
             "| Stack | Change material after (mm) | Height (mm) |", "| --- | --- | --- |",
             "| M3 nut bases | 6, 12, 18, 24 | 30 |", "| M6 nut bases | 9, 18, 27, 36 | 45 |",
             "| Top faces | 3, 6, 9, 12 | 15 |", "",
             "Stacked faces have square top edges so each face supports the next around the perimeter. "
             "They keep the rounded plan corners and M3 countersinks. Two 0.2 mm steps under each screw hole "
             "help bridge the countersink below. Regular prints keep the 1.5 mm top round and plain underside.", "",
             "The stacked base has two 0.2 mm bridge steps under each working hole. These give the first strands straight edges "
             "to span the hex pocket below. The bolt hole stays open. Check separation and bridging on a short strip before a long run.", "",
             "Lengths 17–23 use the P1S diagonal at 45°. The 344 mm strip projects to about 249 mm on each axis. "
             "Keep the supplied orientation to clear the front-left exclusion zone. The next size would exceed the bed.", ""]
    for nut in ("m6","m3"):
        for kind in ("basic","magnet_corner","variety_b"):
            group = [p for p in strips if p["radius_name"]==nut and p["variant"]==kind]
            if not group:
                continue
            lines.extend([f"## {nut.upper()} · {strip_style(kind)}", "",
                          "| Design | Length (mm) | Working nuts per base | Nut bases | Top faces |", "| --- | --- | --- | --- | --- |"])
            for p in sorted(group,key=lambda row:row["height"]):
                prefix = "parts/"+p["id"]+"/"
                layout = p["plate_layout"]
                files = []
                for role in ("base","face"):
                    target = prefix+f"3dpr_layered_{role}.3mf"
                    files.append(f"[{role.title()} 3MF]({target})" if (root/target).is_file() else "—")
                lines.append(f"| [1 × {p['height']}]({prefix}) | {layout['height_mm']} | {len(layout['nuts'])} | {files[0]} | {files[1]} |")
            lines.append("")
    update(root/"STRIPS.md", "\n".join(lines))


def generate(root=ROOT):
    root = Path(root)
    generate_documentation(root)
    strips = []
    for path in sorted(root.glob("parts/*/working.yaml")):
        record = yaml.safe_load(path.read_bytes())
        folder = path.parent
        identity = folder.name
        source = f"config/part_details/{identity}/working.yaml"
        if not (root/source).is_file():
            raise ValueError(f"Missing definition for {identity}")
        details = record["oobb_details"]
        layout = record["plate_layout"]
        if details["width"]==1:
            strips.append(record)
        location = "end" if details["width"]==1 else "corner"
        update(folder/"README_AI.md", f"""# {plate_title(record)} · Build notes

[Overview](./) · [Definition](../../{source}) · [Materialised data](working.yaml) · [Project guide](../../README_AI.md)

{details["reference"]} All dimensions are in millimetres unless marked as OOBB grid units.
The {layout['width_mm']} × {layout['height_mm']} mm plate has a {layout['base_depth']} mm base and a {layout['face_depth']} mm face.
The removable version has {len(layout['nuts'])} working nuts, {len(layout['fasteners'])} joining screws, {len(layout['magnets'])} magnets and {len(layout['mounts'])} plain M6 {location} holes.
For the one-piece version pause after {layout['base_depth']} mm. There are no joining screws in that version.

Edit the definition and run the following from the repository root.

```powershell
python action_make_all.py --filter {identity}
```

The [base](part_1/) and [face](part_2/) keep their indices. A filtered build updates the local project. Run the full build to update the combined 3MFs.
See the [assembly inventory](assembly/parts.csv) and [printer index](plates.yaml) for derived data and any recorded slicer checks.
{details["fit"]} Verify fastener engagement, protrusion and clearance before use.""")
    strip_index(root,strips)
    update(root/"README_AI.md", """# OOBB captive-nut plates · Build guide

[Catalogue](./) · [Definitions](config/part_details/) · [Helper gallery](helper/) · [Validation](presentation/VALIDATION.md)

The design follows the project brief and the [OOBB primitives](https://github.com/oomlout/oomlout_oobb_version_5).
It uses project_base's definition loader, helper registry and indexed printed pieces.
Edit an individual definition before regeneration. Both parts_source and parts are generated.

## Rebuild

Install Python with the OOMP and OOBB libraries available on the Python path, PyYAML, trimesh, rtree, Pillow, PyMuPDF, ReportLab, svglib and the [printer requirements](components/print_profiles/requirements.txt).
Use OpenSCAD with Manifold and Blender with Cycles. Bambu Studio is required for slicing.

```powershell
python working_oomp_populate.py
python working_oomp.py
python action_make_all.py --slice
python action_generate_readmes.py
```

Make All includes population and materialisation. It exports OpenSCAD pairs, standalone pieces, pause models and face DXFs, then builds images, instructions, printer projects, navigation and READMEs. SolidCraft remains outside this pipeline.
Use `python action_make_all.py --filter _1_width_ --slice` for [all one-wide strips](STRIPS.md). Use the last command above for a documentation-only refresh.
The public README uses the OOBB presentation markers. Keep manual notes outside the markers in both guides.

## Geometry and illustrations

[Layout](plate_layout.py) computes the grid and [OpenSCAD](working_scad.py) cuts it. Preserve the existing 5 mm plan radius, flat joint and 1.5 mm upper face round.
Variety B uses plain M6 through-holes at the four corners or the two strip ends. The pause version omits joining screws and retains the mounting holes.
The [stack exporter](working_layered.py) reads `stack_copies`, `stack_slots` and `bridge_layer_mm` from a design record. Only the one-wide definitions enable stacks. See [the print workflow](BUILD_ASSEMBLY.md) before extending them.
The [workshop renderer](working_scene.py) selects the definition marked `main_scene`. It assembles two copies of the production pair on 75 mm centres and places five copies of the bridge-ready base beside them. Run `working_layered.py` before rendering if the base changes. The tube, clamps and bench in the [scene](source_file/image_main/working.blend) are illustrative. See the [mesh sources and seating dimensions](showcase/SOURCES.md).
Run `python working_scene.py` to rebuild the main render and the OOBB catalogue crops.

See [the workflow](BUILD_ASSEMBLY.md) for print and viewer options. Physical performance and public short-link deployment need separate verification.""")
    return generate_navigation(root/"parts")


if __name__ == "__main__":
    generate()
    import working_showcase
    working_showcase.main()
