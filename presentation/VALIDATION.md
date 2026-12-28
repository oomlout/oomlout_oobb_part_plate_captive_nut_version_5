# Combined plate validation

## Strip workshop and guide publication on 2026-12-28

The [Blender fixture](../source_file/image_main/working.blend) uses two
[1 × 9 M6 variety B strips](../parts/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/).
Reopening the saved file confirmed the 9 mm bases, 3 mm faces, eight flush
M3 screws, eight rotated M3 nuts and four saddle bolts. The five bridge-ready
bases touch at 9, 18, 27 and 36 mm. The stack reaches 45 mm. See the
[hardware and prop notes](../showcase/SOURCES.md) for the mounting dimensions.
The Python examples in the 1 × 9 and 7 × 7 M6 variety B guides each exported
the pair and both individual pieces with OpenSCAD.

The navigation check covered 1,625 READMEs and 25,686 local links. All
192 offline books matched the PDF, inventory, page images and links in
their design folders. Staging the [online copies](scripts/stage_viewers.py)
produced a 296.4 MB site. Each online PDF target points to the same revision
as the viewer. Desktop and mobile checks exercised navigation, PDF buttons
and CSV downloads. The offline files retain both embedded downloads.

## One-wide strips on 2026-12-28

The [strip catalogue](../STRIPS.md) covers all 21 lengths from 1×3 through
1×23 on both nut grids with basic, magnetic and M6 mounting ends. The
standard and pause versions share their end features. Only the 126 strip
definitions enable the separate PLA/PETG stacks.

| Check | Result |
| --- | --- |
| Nominal and print-adjusted pairs | 252 meshes, 504 solids and 35,092 functional probes |
| Pause prints | 126 single solids and 18,578 functional probes |
| Individual standard P1S projects | 126 projects with 294 printer plates including 126 insertion pauses |
| Alternating-material projects | 126 base stacks and 126 face stacks with four changes each |
| Stack comparison | All 1,260 volumes match their source meshes. All 1,008 tool changes match the expected copy boundaries. |
| Standard collection | All 576 meshes and bed positions in the 52 combined files match the individual projects, including the 192 pause prints. |
| Catalogue | 192 designs, 384 indexed pieces and 192 offline assembly guides with verified inventory and downloads |
| Rebuild examples | OpenSCAD recreated the M3 1×3 magnetic strip and the M6 1×23 basic strip |
| Project tests | 112 passed and one unused helper template skipped. All eight helper recipes verified. |
| Slicer | No plate warnings on the new projects. Each stack uses five complete volumes and no support paths or insertion pauses. |

The 344 mm strip fits diagonally on the P1S with a projected width of
about 249 mm, a 3 mm minimum bed margin and clearance from the exclusion
zone. A rounded 359 mm strip would require about 259.6 mm on both axes.
The combined files were checked against the sliced individual projects.
The slicer checks for this round covered the individual projects and stacks.

Run `python presentation/scripts/verify_stacks.py` after slicing to compare
each volume with its source and check the two bridge steps, printer slots
and change heights. Physical bridging, release between materials and
fastener fit remain untested.

## Variety B and modular catalogue on 2026-12-26

The 22 new designs add four plain M6 mounting holes to each of the eleven
footprints on both grids. The holes run through the base and face and stay
open on the one-piece print. No magnets or captive nuts go in those holes.
The 44 basic and magnet-corner designs retain their previous nominal,
two-piece and pause STL files byte for byte.

| Check | Result |
| --- | --- |
| Project, helper and web tests | 107 passed, one unused helper template skipped |
| Variety B nominal and print-adjusted pairs | 44 meshes, 88 watertight pieces, 52,292 probes and 88 file hashes |
| Variety B pause prints | 22 single solids, 29,940 probes and 44 file hashes |
| Standalone OpenSCAD exports | 132 bases and faces matched their pair by volume, bounds and bed height |
| Catalogue images | 132 presentation sheets, 396 views and 264 source and image hashes |
| Assembly | 66 booklets and offline viewers with indexed links to all 132 pieces |
| Navigation and documentation | 66 matching STL copies, 610 README files and 7,379 local links checked |
| Individual P1S projects | 66 archives with 168 plates and 198 objects |
| Combined P1S collection | 19 archives with the same 168 plates and 198 objects |
| Slicer checks | 336 plate records with no warnings, 66 pauses after 6 mm and 66 after 9 mm across both sets |

Each archive's SHA-256 matches its recorded slice check. The 44 unchanged
individual archives retain their earlier checks. The 22 new individual
archives and the 19 combined volumes were sliced for this release. The
pause commands in the sliced output match the scheduled heights. For a
standalone STL, set the pause in the slicer as described in the
[insertion guide](../PAUSE_PRINT.md).

The catalogue and the M6 7 × 7 variety B README loaded at widths of 390
and 1100 pixels. The offline viewer for that design passed keyboard
navigation, image, zoom and piece-link checks at both widths. Public
short-link redirects have not been verified online.

The [workshop scene](../source_file/image_main/working.blend) uses the
production M6 7 × 7 variety B mesh. The clamps, fasteners and bench show
an example setup. Physical fit and load capacity remain untested.

## Catalogue expansion on 2026-12-10

The catalogue contains 44 designs across eleven footprints, two nut sizes and
two variants. It includes 3x3, 5x5 through 13x13 and 15x7. Each design
provides its pair as `3dpr.stl` and its one-piece print as `3dpr_pause.stl`.

| Check | Result |
| --- | --- |
| Project tests | 45 passed |
| Nominal and print-adjusted pair meshes | 88 files, 176 watertight pieces |
| Pair probing | 101,256 checks and 176 source/mesh hashes |
| One-piece pause meshes | 44 files with one physical solid each |
| Pause probing | 57,808 checks and 88 source/mesh hashes |
| Catalogue renders | 88 sheets from production geometry |
| Assembly guides | 44 booklets with matching offline viewers and step images |
| Navigation and documentation | 44 byte-identical STL copies, 276 pages and 2,629 local links checked |
| Individual Bambu Studio projects | 44 archives and 112 sliced plates |
| Individual pause commands | 22 after 6 mm and 22 after 9 mm, with no support toolpaths on pause plates |
| Combined Bambu Studio collection | 13 archives and 112 sliced plates with the same 44 pauses |

All 224 plates sliced without plate warnings. The individual and combined
indexes record the results against the SHA-256 of each delivered 3MF.

The pause STL retains the working nut seats and corner magnet cavities. The
Bambu Studio pause plate adds a pause after the 6 mm layer for M3 and the 9 mm
layer for M6. The pause-print object has support generation disabled to keep
the insertion pockets clear. The 12x12 and 13x13 pair projects use separate
base and face plates on the P1S.

The assembly guide links point to the local offline viewers. A published
GitHub Pages URL can be configured through `OOBB_ASSEMBLY_VIEWER_BASE`.
The rebuilt designs have been checked digitally. Physical fit is untested.

## Top-edge and screw-free revision on 2026-11-15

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
