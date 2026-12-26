<!-- oomp:readme:start -->
# M3 12 × 12 captive-nut plate (magnet corners) · Build notes

[Overview](./) · [Definition](../../config/part_details/oobb_part_plate_captive_nut_m3_magnet_corner_12_width_12_height_9_assembly_depth_pair_6_depth/working.yaml) · [Materialised data](working.yaml) · [Project guide](../../README_AI.md)

Project brief and existing captive-nut plate recipe. All dimensions are in millimetres unless marked as OOBB grid units.
The 179 × 179 mm plate has a 6 mm base and a 3 mm face.
The removable version has 481 working nuts, 16 joining screws, 12 magnets and 0 plain M6 corner holes.
For the one-piece version pause after 6 mm. There are no joining screws in that version.

Edit the definition and run the following from the repository root.

```powershell
python action_make_all.py --filter oobb_part_plate_captive_nut_m3_magnet_corner_12_width_12_height_9_assembly_depth_pair_6_depth
```

The [base](part_1/) and [face](part_2/) keep their indices. A filtered build updates the local project. Run the full build to update the combined 3MFs.
See the [assembly inventory](assembly/parts.csv) and [printer index](plates.yaml) for derived data and any recorded slicer checks.
OOBB 3dpr allowances. Physical fit untested. Verify fastener engagement, protrusion and clearance before use.
<!-- oomp:readme:end -->
