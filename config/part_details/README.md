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

The source files record the project assumptions. Fit and load capacity have not been physically tested. A nested oobb_details mapping overrides top-level recipe values. The identity and geometry checks reject conflicts with fixed dimensions. Run [the build](../../README_AI.md) to update derived records, exports and documentation.
