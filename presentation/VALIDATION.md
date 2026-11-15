# Combined plate validation

Verified on 2026-11-14 after switching the project to OpenSCAD-only generation.
Twelve one-line definitions cover M3/M6, 3x3/10x10/15x7 and basic/magnet_corner.
Each nominal and print-adjusted file contains both a base and countersunk face.

| Check | Result |
| --- | --- |
| Project tests | 41 passed |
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
the 1 mm bottom wall. Rim probes distinguish the rounded face edges from the
unrounded base edges. Tests also check overhang requests for every nut, mating
hole positions, symmetric joiner spacing and magnet clearance.

Both 10x10 versions have nine joining screws, including a centre screw. M3
joiners replace working-nut positions; M6 joiners sit between working grid
holes. 15x7 plates measure 224x104 mm; the combined footprint is 224x218 mm.
The 3x3 footprint is 44x98 mm and the 10x10 footprint is 149x308 mm.

The catalogue contact sheet and representative magnet, countersunk-face and
15x7 renders were visually reviewed. The face alone receives 1.5 mm outer rim
rounds; both parts retain R5 plan corners. DXFs are flat face profiles with pilot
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
```

Machine-readable audits/contact sheets are under ignored
`build/presentation/qa/`; render provenance is in `presentation/catalogue.json`,
and SCAD/STL export manifests are stored with each part.

The separate webserver suite was not rerun for this CAD revision. Its previously
observed failures remain outside this change: a missing `Collapsed by default`
label and a detached-command test expecting one launch while observing two.
