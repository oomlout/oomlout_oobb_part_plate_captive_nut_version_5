# Captive-nut plate catalogue presentation

Run `python render_plates.py` after native STL publication, or use
`python action_make_all.py` for the complete pipeline. The eight assemblies
produce sixteen separately printable base/face parts, each in nominal and
print-adjusted geometry. All 32 presentation sheets have angled, top and underside views.

The unchanged production STL is rendered using the inherited Blender studio:
satin teal PLA, orthographic cameras, soft lighting and warm white background.
Sheets are 1600x1000 pixels, identify the nut size, OOBB size, variant and piece,
and report measured mesh dimensions. Parts and navigation show these sheets.
No fasteners are drawn as though included in the printable files.

Blender is discovered from PATH or its standard Windows install location;
`BLENDER_EXE` and `--blender` override this. `--workers 1` limits concurrency.
Source/image hashes, renderer hash and Blender version are in `catalogue.json`.
Unchanged renders are reused. `--force` refreshes lighting-dependent output.
Raw views and logs stay in ignored `build/presentation/`.

Run `python presentation/scripts/verify_plates.py` to verify hashes, image
sizes and README links and generate contact sheets in `build/presentation/qa/`.
Run `python presentation/scripts/verify_geometry.py` to check watertightness,
bounds, single-solid topology, hole/pocket locations and published CAD hashes.
A digital build does not establish physical nut, screw or magnet fit.
