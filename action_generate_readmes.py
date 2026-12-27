"""Rebuild the public catalogue, project_base notes and helper references without CAD."""
from pathlib import Path
import yaml
from helper._framework.documentation import generate_documentation
from working_navigation import generate_navigation, plate_title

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


def generate(root=ROOT):
    root = Path(root)
    generate_documentation(root)
    for path in sorted(root.glob("parts/*/working.yaml")):
        record = yaml.safe_load(path.read_bytes())
        folder = path.parent
        identity = folder.name
        source = f"config/part_details/{identity}/working.yaml"
        if not (root/source).is_file():
            raise ValueError(f"Missing definition for {identity}")
        details = record["oobb_details"]
        layout = record["plate_layout"]
        update(folder/"README_AI.md", f"""# {plate_title(record)} · Build notes

[Overview](./) · [Definition](../../{source}) · [Materialised data](working.yaml) · [Project guide](../../README_AI.md)

{details["reference"]} All dimensions are in millimetres unless marked as OOBB grid units.
The {layout['width_mm']} × {layout['height_mm']} mm plate has a {layout['base_depth']} mm base and a {layout['face_depth']} mm face.
The removable version has {len(layout['nuts'])} working nuts, {len(layout['fasteners'])} joining screws, {len(layout['magnets'])} magnets and {len(layout['mounts'])} plain M6 corner holes.
For the one-piece version pause after {layout['base_depth']} mm. There are no joining screws in that version.

Edit the definition and run the following from the repository root.

```powershell
python action_make_all.py --filter {identity}
```

The [base](part_1/) and [face](part_2/) keep their indices. A filtered build updates the local project. Run the full build to update the combined 3MFs.
See the [assembly inventory](assembly/parts.csv) and [printer index](plates.yaml) for derived data and any recorded slicer checks.
{details["fit"]} Verify fastener engagement, protrusion and clearance before use.""")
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
Use `python action_make_all.py --filter variety_b` for just the new family. Use the last command above for a documentation-only refresh.
The public README uses the OOBB presentation markers. Keep manual notes outside the markers in both guides.

## Geometry and illustrations

[Layout](plate_layout.py) computes the grid and [OpenSCAD](working_scad.py) cuts it. Preserve the existing 5 mm plan radius, flat joint and 1.5 mm upper face round.
Variety B uses four plain M6 through-holes at the outer grid intersections. On M3 plates the joining grid moves inward by one half pitch. The pause version restores M3 working nuts at the joining positions and retains the mounting holes.
The [workshop renderer](working_scene.py) selects the definition marked `main_scene`. It restores the production pair to its assembled position. The tube, clamps, bench and tools in the [scene](source_file/image_main/working.blend) are illustrative.
Run `python working_scene.py` to rebuild the main render and the OOBB catalogue crops.

See [the workflow](BUILD_ASSEMBLY.md) for print and viewer options. Physical performance and public short-link deployment need separate verification.""")
    return generate_navigation(root/"parts")


if __name__ == "__main__":
    generate()
    import working_showcase
    working_showcase.main()
