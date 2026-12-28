# OOMP scene models

The Blender scene uses the display meshes from these exact revisions. Dimensions are in millimetres after glTF import.

- [hardware_bolt_m6_25_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/blob/579e4fe20b197dc501669f77a2bb3c4fe687ffaa/parts/hardware_bolt_m6_25_mm_length/three_d_model/model_display.glb) · [Local GLB](models/bolt25.glb)
- [hardware_bolt_m6_35_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/blob/579e4fe20b197dc501669f77a2bb3c4fe687ffaa/parts/hardware_bolt_m6_35_mm_length/three_d_model/model_display.glb) · [Local GLB](models/bolt35.glb)
- [hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/blob/7ad21ecb3ea4d550bec40ebbd96bc6722c7d2387/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length/three_d_model/model_display.glb) · [Local GLB](models/cs12.glb)
- [hardware_nut_m3](https://github.com/oomlout/oomp_hardware_bolt_version_5/blob/579e4fe20b197dc501669f77a2bb3c4fe687ffaa/parts/hardware_nut_m3/three_d_model/model_display.glb) · [Local GLB](models/nut3.glb)
- [hardware_nut_m6](https://github.com/oomlout/oomp_hardware_bolt_version_5/blob/579e4fe20b197dc501669f77a2bb3c4fe687ffaa/parts/hardware_nut_m6/three_d_model/model_display.glb) · [Local GLB](models/nut6.glb)
- [hardware_washer_m6](https://github.com/oomlout/oomp_hardware_bolt_version_5/blob/579e4fe20b197dc501669f77a2bb3c4fe687ffaa/parts/hardware_washer_m6/three_d_model/model_display.glb) · [Local GLB](models/washer6.glb)

## Workshop fixture

The [featured 1 × 9 M6 variety B strip](../parts/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/) supplies both sets of printed parts. The [renderer](../working_scene.py) separates the two solids in [3dpr.stl](../parts/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/3dpr.stl), centres the face over the base and raises it by 9 mm. The stack uses [the base with bridge steps](../parts/oobb_part_plate_captive_nut_m6_variety_b_1_width_9_height_12_assembly_depth_pair_9_depth/3dpr_base_bridge.stl) at heights of 0, 9, 18, 27 and 36 mm.

The strip axes are 75 mm apart. On each strip, the end bolts are 60 mm either side of centre. The saddle bolts sit 15 mm either side of centre, with a washer on each jaw. The 35 mm bolts start 2.6 mm above the bench and engage the full 5.2 mm nut height. M6 nuts sit in the top pockets at 3.6 mm. The underside M3 nuts turn 90° to match the retaining pockets. Seat all four countersunk heads flush before fitting the end washers.

The maple bench, two split saddles and hollow brass tube are illustrative Blender geometry. The saddles meet a 16 mm outside diameter tube at a centre height of 24 mm, leaving a 0.6 mm gap between the jaws. These props are excluded from the print files and hardware quantities.
