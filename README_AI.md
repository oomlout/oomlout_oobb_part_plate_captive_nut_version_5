<!-- oomp:readme:start -->
# OOBB captive-nut plates · Build guide

[Catalogue](./) · [Definitions](config/part_details/) · [Helper gallery](helper/) · [Validation](presentation/VALIDATION.md)

The design follows the project brief and the [OOBB primitives](https://github.com/oomlout/oomlout_oobb_version_5).
It uses project_base's definition loader, helper registry and indexed printed pieces.
Edit an individual definition before regeneration. Both parts_source and parts are generated.

## Rebuild

Install Python with the OOMP and OOBB libraries available on the Python path, PyYAML, trimesh, rtree, Pillow, PyMuPDF, ReportLab, svglib and the [printer requirements](components/print_profiles/requirements.txt).
Use OpenSCAD with Manifold and Blender with Cycles. Bambu Studio is required for slicing.

```powershell
python working_oomp_populate.py
python working_oomp.py
python action_make_all.py --slice
python action_generate_readmes.py
```

Make All includes population and materialisation. It exports OpenSCAD pairs, standalone pieces, pause models and face DXFs, then builds images, instructions, printer projects, navigation and READMEs. SolidCraft remains outside this pipeline.
Use `python action_make_all.py --filter variety_b` for just the new family. Use the last command above for a documentation-only refresh.
The public README uses the OOBB presentation markers. Keep manual notes outside the markers in both guides.

## Geometry and illustrations

[Layout](plate_layout.py) computes the grid and [OpenSCAD](working_scad.py) cuts it. Preserve the existing 5 mm plan radius, flat joint and 1.5 mm upper face round.
Variety B uses four plain M6 through-holes at the outer grid intersections. On M3 plates the joining grid moves inward by one half pitch. The pause version restores M3 working nuts at the joining positions and retains the mounting holes.
The [workshop renderer](working_scene.py) selects the definition marked `main_scene`. It restores the production pair to its assembled position. The tube, clamps, bench and tools in the [scene](source_file/image_main/working.blend) are illustrative.
Run `python working_scene.py` to rebuild the main render and the OOBB catalogue crops.

See [the workflow](BUILD_ASSEMBLY.md) for print and viewer options. Physical performance and public short-link deployment need separate verification.
<!-- oomp:readme:end -->
