<!-- oomp:readme:start -->
# M6 11 × 11 captive-nut plate (variety B · M6 corners) · Build notes

[Overview](./) · [Definition](../../config/part_details/oobb_part_plate_captive_nut_m6_variety_b_11_width_11_height_12_assembly_depth_pair_9_depth/working.yaml) · [Materialised data](working.yaml) · [Project guide](../../README_AI.md)

Variety B brief. Four plain through-holes at the outer 15 mm grid corners. All dimensions are in millimetres unless marked as OOBB grid units.
The 164 × 164 mm plate has a 9 mm base and a 3 mm face.
The removable version has 117 working nuts, 16 joining screws, 0 magnets and 4 plain M6 corner holes.
For the one-piece version pause after 9 mm. There are no joining screws in that version.

Edit the definition and run the following from the repository root.

```powershell
python action_make_all.py --filter oobb_part_plate_captive_nut_m6_variety_b_11_width_11_height_12_assembly_depth_pair_9_depth
```

The [base](part_1/) and [face](part_2/) keep their indices. A filtered build updates the local project. Run the full build to update the combined 3MFs.
See the [assembly inventory](assembly/parts.csv) and [printer index](plates.yaml) for derived data and any recorded slicer checks.
OOBB 3dpr allowances. Physical fit untested. Verify fastener engagement, protrusion and clearance before use.
<!-- oomp:readme:end -->
