# Plate definitions

Each folder contains one editable project_base definition. The nonempty taxonomy tokens joined by underscores must match the folder name. One parent owns the combined print, the alternative pause print and both printed pieces.

The local **Add Item** form creates a definition without changing generated files. You can also create one in Python from the repository root.

```python
from pathlib import Path
from part_details import create_definition
from working_oomp_populate import plate

create_definition(Path.cwd(), plate(4, 4, "m6", "variety_b"))
```

For manual editing, copy the closest size, update the dimensions and taxonomy, and choose a new catalogue order. Preserve index 1 for the base and 2 for the face. Set the face plate number to 2 when the pair needs separate P1S plates. Keep only one main scene selection across the catalogue.

| Field | Meaning |
| --- | --- |
| width, height | Whole 15 mm OOBB units. Subtract 1 mm from each full outside span. |
| radius_name | M3 uses 7.5 mm pitch and a 6 mm base. M6 uses 15 mm pitch and a 9 mm base. |
| variant | basic, magnet_corner or variety_b |
| depth, assembly_depth | Base and completed thickness in mm. The completed assembly includes the 3 mm face. |
| helpers | [Camera and material recipes](../../helper/) |
| stack_copies | Optional whole-copy stack size. Only the 1×3 through 1×23 strips currently set this to 5. |
| stack_slots | One-based PLA and PETG slots, currently `[2, 4]`. |
| bridge_layer_mm | Thickness of each bridge step, matching the 0.2 mm first and regular layers. |

The [strip index](../../STRIPS.md) links directly to both material stacks per size. Use `plate(1, height, nut, variant)` to choose the correct plate count and defaults for a strip. A length of 17 or more uses separate diagonal layouts. Copy the three stack settings to opt another design into the [stack builder](../../working_layered.py). Verify the footprint, prime tower and sliced tool changes when enabling a new size.

The source files record the project assumptions. Fit and load capacity have not been physically tested. A nested oobb_details mapping overrides top-level recipe values. The identity and geometry checks reject conflicts with fixed dimensions. Run [the build](../../README_AI.md) to update derived records, exports and documentation.
