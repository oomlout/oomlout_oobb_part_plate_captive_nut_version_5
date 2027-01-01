# Captive-nut publication workflow

## One-wide strips and alternating materials

[Find a strip and download both stacks](STRIPS.md). The 14 mm wide strips run from 44 to 344 mm long. The shortest has one working nut between the two end features in the magnet and plain-mount versions. On magnetic strips the two end screws are staggered sideways to clear the pockets. The matching M3 underside seats on M6 strips turn 90° to keep their bridge cuts clear of the upper nut seats. On variety B strips, install the countersunk screws before the two M6 mounting bolts.

Open each 3MF as a project. Keep all volumes in one object and print by layer at 0.2 mm. The wire organizer tray and storage drawer projects use alternating materials at fixed heights. Here, each volume is a complete copy. Slot 2 holds teal PLA and slot 4 holds black PETG. Keep the prime tower enabled. Supports, brims and flushing into the copies are disabled. The separate stack projects have no nut insertion pauses. Let the stack cool before separating it, then install the hardware.

| File | Copies | Change after these heights in mm |
| --- | --- | --- |
| `3dpr_layered_base.3mf` for M3 | 5 × 6 mm | 6, 12, 18, 24 |
| `3dpr_layered_base.3mf` for M6 | 5 × 9 mm | 9, 18, 27, 36 |
| `3dpr_layered_face.3mf` | 5 × 3 mm | 3, 6, 9, 12 |

Each stacked base uses `3dpr_base_bridge.scad` and the adjacent `3dpr_base.scad`. Two underside recesses turn the unsupported circular edge above a nut pocket into a straight span on layer one and a square opening on layer two. The circular bore continues above them. No plug needs removing. Standard single-material bases retain their flat underside.

The five faces in `3dpr_layered_face.3mf` use `3dpr_face_stack.scad` and `3dpr_face_stack.stl`. Their vertical sides meet the top at 90° so each copy supports the full outside perimeter of the next. The 5 mm plan corners, 3 mm thickness and M3 countersinks stay the same. The regular face retains its 1.5 mm top round. Run `python working_layered.py --filter _1_width_ --role face --slice` to rebuild and check only the face stacks.

Each face has two shallow steps on its underside at every countersunk M3 screw position. The first 0.2 mm layer leaves a 7.2 × 3.6 mm slot across the head opening below. The second leaves a 3.6 mm square. The third returns to the 3.6 mm round through-hole. The screw path stays open, and the countersink on top is unchanged. All five copies use the same steps, including the one on the bed. Check the first three layers after each material change in the slicer preview.

Run `python action_make_all.py --filter _1_width_ --slice` to build all strips, or `python working_layered.py --filter _1_width_ --slice` to rebuild just the stacks from exported pieces. The design's `stack_copies` field opts it in. Set `stack_slots` and `bridge_layer_mm` in the same definition. Check the usable bed and tower clearance when extending stacking to wider parts. Each `layered_*.json` records the source, archive hash, copy heights and slot sequence. With `--slice` the recorded tool change Z is the first layer of the new material, 0.2 mm above the completed copy.

Run `python action_make_all.py --slice` after installing OpenSCAD, Blender, Bambu Studio and the dependencies in `components/print_profiles/requirements.txt` plus ReportLab, PyMuPDF and svglib. Edit [the source definitions](config/part_details/) to change the catalogue. The normal build regenerates the production CAD and meshes, studio images, illustrated assembly books, navigation and the P1S print projects. A focused run uses `--filter <part-id-fragment>`.

`python working_assembly.py` rebuilds the assembly books from the current production meshes and the dimensions in `plate_layout.py`. Its render cache is under `build/plate_assembly/`. Each book has its cover on page 1, technical details on page 2, the printed and hardware inventory on page 3, and four cumulative assembly panels on page 4. Generated PDFs, page images, inventory, source hashes and the self-contained HTML viewer live in each part's `assembly/` folder.

`python working_3mf.py --slice` regenerates and validates the combined collection in `output/main/` and each part's own print files. The two-piece format contains one base and one face; a pair that cannot fit together is split into named plates. The `3dpr_pause.stl` file contains one assembled plate. Choose the **Pause print** plate in Bambu Studio to use the programmed pause after 6 mm for M3 or 9 mm for M6. Set that pause manually if slicing the STL. See [pause-print details](PAUSE_PRINT.md). Existing P1P projects are retained in the relevant part's `reference/` folder.

Each offline assembly guide contains all eight illustrated pages, the full PDF and the parts CSV for the removable-face build. Save the HTML file, open it locally and use **Save PDF** or **Parts CSV**. The one-piece alternative follows the [pause insertion instructions](PAUSE_PRINT.md). Both standard routes print the face. The optional laser DXF is an alternative process.

Use `python working_assembly.py --viewers-only` after editing the reader template. This checks the source STL and PDF hashes and compares the inventory to the assembly manifest before embedding the downloads. Run the full assembly build after a geometry, hardware or step change. Run `python action_generate_readmes.py` to refresh the plate links. The Pages workflow runs [stage_viewers.py](presentation/scripts/stage_viewers.py) to publish the online guides. Each hosted guide keeps its eight illustrated pages and CSV. **Open PDF** retrieves the matching PDF from the same Git revision. For a fully offline copy, use the **Offline assembly guide (HTML)** link in the size table. Override the hosted address with `OOBB_ASSEMBLY_VIEWER_BASE` when deploying a mirror.

The 10 × 3 mm magnet is listed by its dimensions because no verified OOMP hardware record was found; the generated guide does not assign it an invented OOMP link. Indexed links are generated locally. Live redirects must be verified after deployment.

Run `python presentation/scripts/verify_viewers.py --browser` with Playwright Chromium to check every published guide and both downloads offline. Omit `--browser` for the inventory, file, page and link checks alone.
