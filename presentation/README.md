# Combined captive-nut plate presentation

`python action_make_all.py` populates the 66 printable designs, materializes
OOMP metadata, generates OpenSCAD sources/STLs/previews and flat face DXFs, then
renders and documents the catalogue. SolidCraft is disabled throughout this path.
Its source code and configuration remain for reference; generated native CAD,
STEP, previews and native build caches have been removed.

Each nominal/print-adjusted SCAD and STL contains both the base and countersunk
3 mm face laid flat, with a 10 mm Y gap. The footprint of each piece is 15 mm
per OOBB unit minus 1 mm per axis. The assembled 12x12 and 13x13 plates measure
179x179 mm and 194x194 mm. The P1S print projects supply separate base and face
plates whenever the pair exceeds the bed.

The face uses a 1.5 mm top outer edge round and a flat underside, while the base's top/bottom edges remain
unrounded. Both retain R5 plan corners. Magnet pockets open beside the working
nuts and end 1 mm above the bottom. The 10x10 joining grid includes its centre.
All nut cutters retain OOBB overhangs. DXFs provide flat face profiles and pilot
holes; edge rounding and countersinking require subsequent machining.

Variety B has four plain M6 through-holes at the outer grid positions. The two-layer and pause models share those positions. Indexed exports keep the base in part_1 and face in part_2. [Project guide](../README_AI.md)

The editable [Blender scene](../source_file/image_main/working.blend) shows the actual M6 7 × 7 pair in assembly position. The clamps, tube and tools illustrate one application. `python working_scene.py` renders the scene and refreshes the main image crops.

`python render_plates.py` refreshes 132 presentation sheets (396 views) directly
from the OpenSCAD meshes. The inherited Blender studio uses satin teal PLA,
orthographic cameras and a warm white background. Each 1600x1000 sheet includes
angled, top and underside views of both pieces and their measured footprint.
No renderer bevels or other geometry modifications are applied.

`presentation/catalogue.json` retains mesh/image hashes and renderer provenance.
Export manifests beside the parts retain self-contained SCAD and STL hashes.
Unchanged exports and renders are reused. `--force` refreshes renders;
`--workers 1` limits Blender concurrency. Blender is found on PATH or in its
Windows install directory; `BLENDER_EXE` or `--blender` can override it.

```powershell
python -m unittest discover -s tests
python presentation/scripts/verify_geometry.py
python presentation/scripts/verify_plates.py
python presentation/scripts/verify_pieces.py
python presentation/scripts/verify_pause_print.py
```

The geometry audit requires two separate watertight shells per mesh and probes
holes, nut seats, magnet floors/openings, countersinks and face/base edge shapes.
The presentation audit verifies hashes, dimensions and README links, and creates
review contact sheets under ignored `build/presentation/qa/`.
See [the validation record](VALIDATION.md). Physical hardware fit is untested.

The additional pause-print files omit all joining screws, countersinks and
underside joining-nut pockets. M3 joining positions return to the working nut
grid. Each design publishes `3dpr_pause.stl`. The Bambu Studio pause plate
stops after 6 mm (M3) or 9 mm (M6), as checked in sliced G-code. See
[the pause-print guide](../PAUSE_PRINT.md).

The shared OOBB `oobb_rounded_rectangle_rounded` primitive now accepts optional
`radius_top` and `radius_bottom`. This project sets them to 1.5 and 0; omitted
options leave the library's existing behavior unchanged. The implementation
and regression tests live in the sibling `oomlout_oobb_version_5` repository.
