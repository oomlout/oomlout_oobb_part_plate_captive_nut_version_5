# OpenSCAD generation; retained SolidCraft code

SolidCraft is no longer part of this project's generation pipeline. All twelve
assembly definitions explicitly set `run_scad: true` and `run_solidcraft: false`.
`working.run` does not invoke the native backend, even with a stale native flag.
`action_make_all.py` produces self-contained OpenSCAD, binary STL, preview PNG,
face DXF, Blender presentation sheets and Markdown navigation.

`working_solidcraft.py`, its configuration and the native adapter components
remain as reference code. Published native files and generated native caches
have been deleted, including those in the old circle archive. Restoring native
support would require adapting it to the new combined pair and rounded-face
recipe; it is not a supported output of the current project.

## Definitions and geometry

Twelve one-line `plate(...)` definitions in `working_oomp_populate.py` expand to
one catalogue record each. `working_oomp.py` records layout coordinates and
`working_scad.py` draws the base and face into the same file. Both sit on Z=0;
the face is shifted along Y by the plate height plus 10 mm. Nominal and
print-adjusted variants each contain the complete pair.

OOBB primitives provide plates, holes, nuts and countersunk screws. Every nut
uses `overhang=True`. The shared OOBB rounded-rectangle primitive supplies the face's R1.5 top rim
rounding and flat underside; the base retains unrounded top/bottom edges. Joining screws form a
symmetric grid with intervals at most 75 mm, including the 10x10 centre.

Magnets load from the working-nut side into diameter-10 mm blind pockets,
leaving exactly 1 mm at the bottom. Pocket depth is 8 mm in the M6 base and
5 mm in the M3 base. Conflicting working grid positions are omitted from both
pieces. The deterministic corner packing retains at least 1 mm lateral walls.

Run `python action_make_all.py` for the complete build. The legacy
`action_make_plate_3x3x3.py` entry builds the combined M6 basic 3x3 pair.
See `presentation/README.md` for verification and render commands.
