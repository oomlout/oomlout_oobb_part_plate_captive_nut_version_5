# Captive-nut plate CAD pipeline

The catalogue starts in `working_oomp_populate.py`: eight one-line `plate(width,
height, radius_name, variant)` definitions create paired base/face source entries.
`working_oomp.py` materializes them and stores the computed layout coordinates.
`working_scad.py` draws the pieces with OOBB plate, hole and nut primitives.
`working_solidcraft.py` calls the same recipe using the native OOBB adapter.
`plate_layout.py` owns spacing, collision exclusions and symmetric magnet packing.

M6: 15 mm pitch, 9 mm base, 3 mm face. M3: 7.5 mm pitch, 6 mm base, 3 mm face.
Both 3x3 versions are 44x44 mm; 10x10 versions are 149x149 mm. Nut seats open
upward and meet the underside of the face, placing their tops 3 mm below the
assembled top. True nut depths are 5 mm / 2.5 mm; print depths are 5.5 mm / 3 mm.
Every nut primitive sets `overhang=True`, including the underside M3 nuts.

Face fasteners occupy four corners of a symmetric fastening rectangle, plus
regularly spaced edge positions where needed. The largest interval is five
OOBB units (75 mm). M6 uses the interstitial grid inside the outer hole rows
because separate M3 corner nuts cannot fit beside the outer M6 nuts at the
physical corners. M3 uses and replaces its outer grid positions, except on the
3x3 magnet version, where retaining screws move one half-grid step inward so
the magnets occupy the physical corners. Faces use
OOBB M3 countersunk head recesses: 1.7 mm nominal depth and 1.9 mm print depth
in the 3 mm sheet. Head tops are flush; laser faces contain pilot holes and
require countersinking after cutting. Screw length includes the head.

`magnet_corner` uses 10 mm diameter, 3 mm deep underside pockets. The maximum
symmetric subset of a two-row packing in each 22 mm corner zone is selected;
1 mm minimum walls are checked conservatively against nut and bridge envelopes.
Conflicting working holes and nuts are omitted in both pieces. This preserves
all assembly fasteners. Nominal magnet pockets need a trial fit with real stock.
Coordinates and hardware counts are recorded in each `working.yaml` and README.

## Commands

```powershell
python action_make_all.py
python working_solidcraft.py --filter m6_basic_3_width --stl --extras
python render_plates.py
python working_navigation.py
python -m unittest discover -s tests
python presentation/scripts/verify_geometry.py
python presentation/scripts/verify_plates.py
```

`action_make_all.py` retains the population, OOMP, OpenSCAD, native CAD, render
and documentation pipeline. SolidCraft exports the production STLs. Native
STEP files and previews remain enabled. Native and SCAD nominal/print modes
share the same layout; face DXFs are suitable as flat profiles. Base geometry
contains blind pockets and cannot be manufactured from a single laser outline.
The legacy `action_make_plate_3x3x3.py` filename now builds the 3x3 M6 basic pair.

The old circle definitions, generated parts and circle-only verification code
were moved to ignored `.archives/circle-starter/`. They are outside the active
catalogue and will not be recreated by population. No shared OOBB library was
modified.
