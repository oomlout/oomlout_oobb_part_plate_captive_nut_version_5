# One-piece pause-print format

Each STL is a single assembled plate with a 1.5 mm rounded top rim and a flat underside. The pause version omits joining-screw holes, countersinks and underside joining-nut pockets. M3 positions formerly occupied by joiners are restored to working captive-nut positions. The ordinary two-piece format retains its assembly screws and now also has a flat-bottomed face.

- M3: `3dpr_pause_print_at6mm.stl` (9 mm total thickness).
- M6: `3dpr_pause_print_at9mm.stl` (12 mm total thickness).

Finish printing the base through the height in the filename, then pause **before the first layer above that height**. Insert the working grid nuts into the open top pockets; insert magnets at this stage for `magnet_corner`. Resume to print the face over them. For example, with 0.2 mm layers, pause before the 6.2 mm or 9.2 mm layer after completing 6.0 mm or 9.0 mm. The STL itself does not contain a machine pause command: set it in the slicer.

Working nut seats, overhangs, working holes and magnet pockets remain. No face-assembly screws are needed or provided in this format. Physical print and hardware fit are untested.

Each folder also contains a self-contained SCAD with the same pause-height name and a source/mesh hash manifest. `python action_make_pause_print.py` adds or refreshes only this format. Normal STL generation includes it automatically. Use `--filter` to select one assembly.

| Nut | Size | Variant | Additional STL |
| --- | --- | --- | --- |
| M3 | 10x10 | basic | [Download](parts/oobb_part_plate_captive_nut_m3_basic_10_width_10_height_9_assembly_depth_pair_6_depth/3dpr_pause_print_at6mm.stl) |
| M3 | 15x7 | basic | [Download](parts/oobb_part_plate_captive_nut_m3_basic_15_width_7_height_9_assembly_depth_pair_6_depth/3dpr_pause_print_at6mm.stl) |
| M3 | 3x3 | basic | [Download](parts/oobb_part_plate_captive_nut_m3_basic_3_width_3_height_9_assembly_depth_pair_6_depth/3dpr_pause_print_at6mm.stl) |
| M3 | 10x10 | magnet_corner | [Download](parts/oobb_part_plate_captive_nut_m3_magnet_corner_10_width_10_height_9_assembly_depth_pair_6_depth/3dpr_pause_print_at6mm.stl) |
| M3 | 15x7 | magnet_corner | [Download](parts/oobb_part_plate_captive_nut_m3_magnet_corner_15_width_7_height_9_assembly_depth_pair_6_depth/3dpr_pause_print_at6mm.stl) |
| M3 | 3x3 | magnet_corner | [Download](parts/oobb_part_plate_captive_nut_m3_magnet_corner_3_width_3_height_9_assembly_depth_pair_6_depth/3dpr_pause_print_at6mm.stl) |
| M6 | 10x10 | basic | [Download](parts/oobb_part_plate_captive_nut_m6_basic_10_width_10_height_12_assembly_depth_pair_9_depth/3dpr_pause_print_at9mm.stl) |
| M6 | 15x7 | basic | [Download](parts/oobb_part_plate_captive_nut_m6_basic_15_width_7_height_12_assembly_depth_pair_9_depth/3dpr_pause_print_at9mm.stl) |
| M6 | 3x3 | basic | [Download](parts/oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_pair_9_depth/3dpr_pause_print_at9mm.stl) |
| M6 | 10x10 | magnet_corner | [Download](parts/oobb_part_plate_captive_nut_m6_magnet_corner_10_width_10_height_12_assembly_depth_pair_9_depth/3dpr_pause_print_at9mm.stl) |
| M6 | 15x7 | magnet_corner | [Download](parts/oobb_part_plate_captive_nut_m6_magnet_corner_15_width_7_height_12_assembly_depth_pair_9_depth/3dpr_pause_print_at9mm.stl) |
| M6 | 3x3 | magnet_corner | [Download](parts/oobb_part_plate_captive_nut_m6_magnet_corner_3_width_3_height_12_assembly_depth_pair_9_depth/3dpr_pause_print_at9mm.stl) |

Validate this format with `python presentation/scripts/verify_pause_print.py`.
