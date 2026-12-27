<!-- oomp:readme:start -->
# OOBB captive-nut plates · Build guide

<!-- workshop:start -->
## Recreate the featured design

[Design](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/README.md) · [Part notes](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/README_AI.md) · [Edit inputs](config/part_details/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/working.yaml) · [Resolved record](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/working.yaml) · [Populated record](parts_source/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/working.yaml)

Full ID `oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth`

Input | Value
---|---
`width` | `7`
`height` | `7`
`radius_name` | `m6`
`variant` | `variety_b`
`piece` | `pair`
`assembly_depth` | `12`
`depth` | `9`
`item_specific` | `captive_nut_m6_variety_b`
`catalogue_order` | `51`
`pitch_mm` | `15`
`face_depth_mm` | `3`
`plan_radius_mm` | `5`
`face_top_radius_mm` | `1.5`
`material` | `PLA`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad', 'part_2/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare working nuts and retaining fasteners against the hole map. Check insertion direction, the face thickness and any required print pause. Verify the nut size and assembly method first. For this example the 9 mm base and 3 mm face give a 12 mm stack.

[Layout SCAD](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/3dpr.scad) · [Layout STL](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/3dpr.stl) · [Printer project](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/working.3mf) · [Plate assignments](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/plates.yaml) · [Assembly PDF](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/assembly/assembly_instructions.pdf) · [First of 2 indexed pieces](parts/oobb_part_plate_captive_nut_m6_variety_b_7_width_7_height_12_assembly_depth_pair_9_depth/part_1/)

## Rebuild the documentation

Edit the full-ID YAML in `config/part_details/` and preserve its taxonomy.

Edit [working_ai.yaml](working_ai.yaml) for descriptions, links and individual design notes. The [templates](showcase/templates/) control the layout. Install the documentation dependencies with `python -m pip install -r showcase/requirements.txt`.

Each design has its own `parts/<full-id>/README_AI.md`. Run `python working_showcase.py` to refresh the workshop sections and `python working_showcase.py --check` to detect drift. Run `python working_showcase.py --render` to rebuild the [Blender scene](source_file/image_main/working.blend).
<!-- workshop:end -->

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

See [the workflow](BUILD_ASSEMBLY.md) for print and viewer options. Physical performance and public short-link deployment need separate verification.
<!-- oomp:readme:end -->
