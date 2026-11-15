# Combined captive-nut plate presentation

`python action_make_all.py` populates the twelve one-line definitions, materializes
OOMP metadata, generates OpenSCAD sources/STLs/previews and flat face DXFs, then
renders and documents the catalogue. SolidCraft is disabled throughout this path.
Its source code and configuration remain for reference; generated native CAD,
STEP, previews and native build caches have been removed.

Each nominal/print-adjusted SCAD and STL contains both the base and countersunk
3 mm face laid flat, with a 10 mm Y gap. The 3x3, 10x10 and 15x7 assemblies are
44x44, 149x149 and 224x104 mm. Their combined printing footprints are 44x98,
149x308 and 224x218 mm. Split/rearrange the two shells in a slicer if needed.

The face uses 1.5 mm outer edge rounds, while the base's top/bottom edges remain
unrounded. Both retain R5 plan corners. Magnet pockets open beside the working
nuts and end 1 mm above the bottom. The 10x10 joining grid includes its centre.
All nut cutters retain OOBB overhangs. DXFs provide flat face profiles and pilot
holes; edge rounding and countersinking require subsequent machining.

`python render_plates.py` refreshes 24 presentation sheets (72 views) directly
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
```

The geometry audit requires two separate watertight shells per mesh and probes
holes, nut seats, magnet floors/openings, countersinks and face/base edge shapes.
The presentation audit verifies hashes, dimensions and README links, and creates
review contact sheets under ignored `build/presentation/qa/`.
See [the validation record](VALIDATION.md). Physical hardware fit is untested.
