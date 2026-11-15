# Native nut bridge reuse

The shared compiler already creates associative masters for repeated hex nuts
and cylindrical holes. This project extends that existing mechanism to the
identical rectangular bridge blocks emitted by `oobb_nut(overhang=True)`.

Only nut-intent cubes are admitted; XYZ size is the reuse key. Placements remain
separate editable Move/Copy features. This changes neither the OOBB geometry nor
its print allowance. The context manager restores the shared compiler globals
on success or failure, and does not edit the shared helper installation.

Large compound cuts are split into successive groups of at most 32 tools.
This is the exact set identity A minus (B union C) = (A minus B) minus C.
All command-index bindings, including shared binding objects, are remapped
to the resulting timeline. Tests cover this remapping and context restoration.
