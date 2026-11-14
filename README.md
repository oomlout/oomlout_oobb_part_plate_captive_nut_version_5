<!-- oobb-presentation:start -->
# OOBB captive-nut plates

AI-generated images and instructions. Errors possible.

## Summary

Parametric two-piece OOBB plates with captive M6 or M3 nuts and removable faces. This repository includes editable SolidCraft and OpenSCAD sources, print-adjusted STL files and laser-cut outlines.

This is an entirely AI-generated coding project. The generated outputs are included and usually work, but the main purpose of publishing it is to give others a starting point for modifying the project with their own AI tools.

![AI-generated CAD preview of an OOBB plate](parts/oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_base_9_depth/3dpr_presentation.png)

Representative plate: [oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_base_9_depth](parts/oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_base_9_depth/).

## Details

The current generated catalogue contains **16 parts**. [Browse OOBB navigation by size](navigation_oobb/oobb/part/plate/).

Run `python action_make_all.py` to rebuild the configured selection. Run `python working_navigation.py` to refresh only documentation and navigation.

OpenSCAD STL export is disabled in make-all; printable meshes come from SolidCraft. Navigation contains Markdown and OOMP ID text files linking to the canonical files in `parts`.

Run `python render_plates.py` to refresh the studio renders and documentation. Unchanged meshes reuse their existing renders.

Eight one-line definitions in `working_oomp_populate.py` expand to sixteen base/face parts. Sizes 3x3 and 10x10 are 44x44 mm and 149x149 mm, including the M3 half-grid version. M6 uses a 15 mm grid and a 9+3 mm assembly; M3 uses a 7.5 mm grid and a 6+3 mm assembly. Working nut tops are 3 mm below the assembled face. All nuts enable OOBB overhang geometry.

Face fasteners are spaced equally around the perimeter with gaps no greater than 75 mm (five OOBB units). M6 fasteners sit between the outer grid rows, avoiding the working nuts. M3 fasteners replace working-nut positions and receive their nuts from underneath. On the 3x3 M3 magnet variant, the retaining rectangle moves one half-grid step inward to leave the actual corners for magnets.

`basic` retains the full working grid except M3 fastening positions. `magnet_corner` packs nominal 10x3 mm underside pockets into 22 mm corner zones, using the largest symmetric subset of a two-row layout. There is at least 1 mm between pockets, neighbouring features and the outline. Conflicting working holes and nuts are omitted from both pieces. M6 has four magnets in either size; M3 has four at 3x3 and twelve at 10x10. This is a deterministic corner packing, not a claim of globally optimal circle packing.

## Parts

Choose a matching base and face. Each part page lists working nuts, M3 assembly hardware and magnets, links its partner and includes complete coordinates in the metadata.

## Assembly

Seat working nuts from above, cover with the 3 mm face and secure with M3 countersunk screws into underside nuts. Use nominal 12 mm M3 screws for M6 assemblies or 10 mm for M3 assemblies; the latter protrude about 1 mm underneath. Check actual engagement. Insert magnets from below and verify polarity before securing them. Trial-print a small pair to confirm fit.
<!-- oobb-presentation:end -->
