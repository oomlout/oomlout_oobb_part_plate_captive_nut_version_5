# Combined plate validation

Verified on 2026-11-15 after introducing top-only face rounding and screw-free pause prints.
Twelve one-line definitions cover M3/M6, 3x3/10x10/15x7 and basic/magnet_corner.
Each nominal and print-adjusted file contains both a base and countersunk face.

| Check | Result |
| --- | --- |
| Project tests | 44 passed |
| Shared primitive regression tests | 4 passed |
| Optional edge-profile mesh cases | 5 passed (top, bottom, unequal, square, both) |
| Production meshes | 24 OpenSCAD STL files |
| Printed pieces | 48 watertight shells; exactly two per file |
| Functional geometry probes | 23,824 passed |
| SCAD/STL hashes | 48 verified |
| Self-contained SCAD | All 24 files have no external includes |
| Presentation | 24 sheets, 72 views; 48 source/image hashes verified |
| Documentation | 325 local links resolved across 81 catalogue README pages |
| Face laser profiles | 12 DXFs generated |
| Native artifacts | No SolidCraft/STEP/native STL/PNG/JSON artifacts remain |

The geometry audit checks exact piece bounds, a 10 mm separation between the
printed pieces, positive volume, consistent winding and expected hole topology.
It probes all working/fastening holes, top working-nut seats and their floors,
underside retaining nuts, countersunk recesses and material below them. Magnet
probes verify material at Z=0.95 mm, void at Z=1.05 mm and an open top, confirming
the 1 mm bottom wall. Rim probes verify the rounded face top, flat face
underside and unrounded base edges. Tests also check overhang requests for every nut, mating
hole positions, symmetric joiner spacing and magnet clearance.

Both 10x10 versions have nine joining screws, including a centre screw. M3
joiners replace working-nut positions; M6 joiners sit between working grid
holes. 15x7 plates measure 224x104 mm; the combined footprint is 224x218 mm.
The 3x3 footprint is 44x98 mm and the 10x10 footprint is 149x308 mm.

The catalogue contact sheet and representative magnet, countersunk-face and
15x7 renders were visually reviewed. The face alone receives a 1.5 mm top rim
round and has a flat underside; both parts retain R5 plan corners. DXFs are flat face profiles with pilot
holes, requiring subsequent countersinking and edge finishing. Physical nut,
screw, magnet and printer fit have not been tested.

SolidCraft code/configuration remains, but the generation orchestrator ignores
stale native flags. Native models, STEP exports, previews and build caches were
removed. The former separate-piece catalogue is archived outside active parts.

Reproduce the checks with:

```powershell
python -m unittest discover -s tests
python presentation/scripts/verify_geometry.py
python presentation/scripts/verify_plates.py
python presentation/scripts/verify_pause_print.py
```

Machine-readable audits/contact sheets are under ignored
`build/presentation/qa/`; render provenance is in `presentation/catalogue.json`,
and SCAD/STL export manifests are stored with each part.

The separate webserver suite was not rerun for this CAD revision. Its previously
observed failures remain outside this change: a missing `Collapsed by default`
label and a detached-command test expecting one launch while observing two.

## Pause-print and shared primitive revision

All twelve pause-print meshes pass 13,610 functional probes and 24 SCAD/STL
hash checks. They contain one physical solid each, with no joining countersinks,
joining bores or underside joining-nut pockets. M3 joining positions return to
working nut positions. The pause heights remain 6 mm for M3 and 9 mm for M6.
Nut seats, overhang requests, magnet floor thickness and the resumed face covers
are checked. The M3/M6 3x3 magnet pause meshes were reviewed in the studio style.

The shared `oobb_rounded_rectangle_rounded` component now supports optional
`radius_top` and `radius_bottom`. The project uses 1.5 and 0. Calls without the
new options still use the untouched legacy implementation. Three pre-change
component hashes, including a translated/rotated negative cutter, match exactly.
Five actual profile meshes verify top-only, bottom-only, unequal, zero and equal
edge radii. No other project's geometry was regenerated. Two user 3MF files were
hashed before and after this rebuild and remain unchanged.
