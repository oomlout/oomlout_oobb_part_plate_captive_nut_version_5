<!-- oobb-presentation:start -->
# OOBB captive-nut plates

AI-generated images and instructions. Errors possible.

## Summary

Parametric two-piece OOBB plates with captive M6 or M3 nuts and removable faces. Each file contains both pieces. The repository includes editable OpenSCAD sources, print-adjusted STL files and flat face DXFs.

This is an entirely AI-generated coding project. The generated outputs are included and usually work, but the main purpose of publishing it is to give others a starting point for modifying the project with their own AI tools.

![AI-generated CAD preview of an OOBB plate](parts/oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_pair_9_depth/3dpr_presentation.png)

Representative plate: [oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_pair_9_depth](parts/oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_pair_9_depth/).

## Details

The current generated catalogue contains **12 parts**. [Browse OOBB navigation by size](navigation_oobb/oobb/part/plate/).

Run `python action_make_all.py` to rebuild the configured selection. Run `python working_navigation.py` to refresh only documentation and navigation.

All printable meshes come from OpenSCAD. SolidCraft code is retained but is not used by the generation pipeline. Navigation contains Markdown and OOMP ID text files linking to the canonical files in `parts`.

Run `python render_plates.py` to refresh the studio renders and documentation. Unchanged meshes reuse their existing renders.

Twelve one-line definitions in `working_oomp_populate.py` generate twelve combined base/face pairs. Sizes 3x3, 10x10 and 15x7 are 44x44 mm, 149x149 mm and 224x104 mm, including the M3 half-grid versions. M6 uses a 15 mm grid and a 9+3 mm assembly; M3 uses a 7.5 mm grid and a 6+3 mm assembly. Working nut tops are 3 mm below the assembled face. All nuts enable OOBB overhang geometry.

Face fasteners form a symmetric grid with gaps no greater than 75 mm (five OOBB units), including internal joiners. Both 10x10 versions have nine fixings, including one at the centre. Intervals differ by at most one hole pitch when an exact division is impossible. M6 fasteners sit between the outer grid rows, avoiding the working nuts. M3 fasteners replace working-nut positions and receive their nuts from underneath. On the 3x3 M3 magnet variant, the retaining rectangle moves one half-grid step inward to leave the actual corners for magnets.

`basic` retains the full working grid except M3 fastening positions. `magnet_corner` packs nominal 10 mm diameter pockets for 3 mm thick magnets into 22 mm corner zones, using the largest symmetric subset of a two-row layout. There is at least 1 mm between pockets, neighbouring features and the outline. Conflicting working holes and nuts are omitted from both pieces. Magnets load from the working-nut side; all pocket floors leave exactly 1 mm of material above the underside. Pocket depth is 8 mm for M6 and 5 mm for M3. This is a deterministic corner packing, not a claim of globally optimal circle packing.

## Parts

Each printable file contains both pieces laid flat, separated by 10 mm along Y. The face has the previous 1.5 mm top/bottom rim rounds; the base retains square top/bottom edges. Both keep R5 plan corners. Each part page lists working nuts, M3 assembly hardware and magnets, and includes complete coordinates in the metadata.

## Assembly

Seat working nuts from above, cover with the 3 mm face and secure with M3 countersunk screws into underside nuts. Use nominal 12 mm M3 screws for M6 assemblies or 10 mm for M3 assemblies; the latter protrude about 1 mm underneath. Check actual engagement. Insert magnets from above before fitting the face and verify polarity before securing them. Trial-print a small pair to confirm fit.
<!-- oobb-presentation:end -->
