# One-piece pause print

Open the design's `working.3mf` in Bambu Studio and select its **Pause print**
plate. The Bambu Lab P1S profile pauses after the base is complete and before
printing the face over the nuts. Supports are disabled for this object so the
pockets stay clear.

| Working nuts | Pause after | Final thickness |
| --- | --- | --- |
| M3 | 6 mm | 9 mm |
| M6 | 9 mm | 12 mm |

1. Print until the machine pauses.
2. Seat the working nuts fully in the pockets. For magnet-corner plates, load
   the magnets and check their polarity. On variety B leave the four M6 corner holes clear.
3. Resume printing to close the pockets under the top face.

If you use `3dpr_pause.stl` in another slicer, add the pause yourself. With
0.2 mm layers, finish the 6.0 mm or 9.0 mm layer and pause before printing
the 6.2 mm or 9.2 mm layer. The STL stores the assembled geometry.

The one-piece format uses the working nut grid and a 1.5 mm rounded top rim.
The two-piece `3dpr.stl` contains the base and separate countersunk face.
See the part README for the nut count and [the print plate guide](output/main/README.md)
for the names and locations of the Bambu Studio projects.

Regenerate the one-piece meshes with `python action_make_pause_print.py`.
Run `python working_3mf.py --slice` to rebuild the projects and check the
pause commands in the sliced G-code. Physical fit and printing are untested.
