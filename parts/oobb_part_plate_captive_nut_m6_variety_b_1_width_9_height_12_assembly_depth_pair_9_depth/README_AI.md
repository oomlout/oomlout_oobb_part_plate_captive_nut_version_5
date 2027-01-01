<!-- oomp:readme:start -->
# M6 1 × 9 captive-nut plate (Variety B · M6 end holes) · Build notes

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth`

Input | Value
---|---
`width` | `1`
`height` | `9`
`radius_name` | `m6`
`variant` | `variety_b`
`piece` | `pair`
`assembly_depth` | `12`
`depth` | `9`
`item_specific` | `captive_nut_m6_variety_b`
`pitch_mm` | `15`
`face_depth_mm` | `3`
`plan_radius_mm` | `5`
`face_top_radius_mm` | `1.5`
`material` | `PLA`
`helpers.blender` | `blender/printed`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth"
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

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — Compare working nuts and retaining fasteners against the hole map. Check insertion direction, the face thickness and any required print pause. Each strip takes seven working M6 nuts. Fit the four M3 face screws flush before adding washers over the plain M6 end holes. The example uses two strips on 75 mm centres.

[Bridge recess SCAD](3dpr_base_bridge.scad) · [Square-edge stack face SCAD](3dpr_face_stack.scad) · [Base stack record](layered_base.json) · [Face stack record](layered_face.json) · [Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 2 indexed pieces](part_1/)
<!-- workshop:end -->

[Overview](./) · [Definition](../../config/part_details/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/working.yaml) · [Materialised data](working.yaml) · [Project guide](../../README_AI.md)

One-wide strip with a single row of working nuts and removable face. All dimensions are in millimetres unless marked as OOBB grid units.
The 14 × 134 mm plate has a 9 mm base and a 3 mm face.
The removable version has 7 working nuts, 4 joining screws, 0 magnets and 2 plain M6 end holes.
For the one-piece version pause after 9 mm. There are no joining screws in that version.

Edit the definition and run the following from the repository root.

```powershell
python action_make_all.py --filter oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth
```

The [base](part_1/) and [face](part_2/) keep their indices. A filtered build updates the local project. Run the full build to update the combined 3MFs.
See the [assembly inventory](assembly/parts.csv) and [printer index](plates.yaml) for derived data and any recorded slicer checks.
OOBB 3dpr allowances. Physical fit untested. Verify fastener engagement, protrusion and clearance before use.
<!-- oomp:readme:end -->
