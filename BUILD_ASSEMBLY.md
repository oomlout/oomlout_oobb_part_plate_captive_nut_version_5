# Captive-nut publication workflow

Run `python action_make_all.py --slice` after installing OpenSCAD, Blender, Bambu Studio and the dependencies in `components/print_profiles/requirements.txt` plus ReportLab, PyMuPDF and svglib. Edit [the source definitions](config/part_details/) to change the catalogue. The normal build regenerates the production CAD and meshes, studio images, illustrated assembly books, navigation and the P1S print projects. A focused run uses `--filter <part-id-fragment>`.

`python working_assembly.py` rebuilds the assembly books from the current production meshes and the dimensions in `plate_layout.py`. Its render cache is under `build/plate_assembly/`. Each book has its cover on page 1, technical details on page 2, the printed and hardware inventory on page 3, and four cumulative assembly panels on page 4. Generated PDFs, page images, inventory, source hashes and the self-contained HTML viewer live in each part's `assembly/` folder.

`python working_3mf.py --slice` regenerates and validates the combined collection in `output/main/` and each part's own print files. The two-piece format contains one base and one face; a pair that cannot fit together is split into named plates. The `3dpr_pause.stl` file contains one assembled plate. Choose the **Pause print** plate in Bambu Studio to use the programmed pause after 6 mm for M3 or 9 mm for M6. Set that pause manually if slicing the STL. See [pause-print details](PAUSE_PRINT.md). Existing P1P projects are retained in the relevant part's `reference/` folder.

Each offline assembly guide contains all eight illustrated pages, the full PDF and the parts CSV for the removable-face build. Save the HTML file, open it locally and use **Save PDF** or **Parts CSV**. The one-piece alternative follows the [pause insertion instructions](PAUSE_PRINT.md). Both standard routes print the face. The optional laser DXF is an alternative process.

Use `python working_assembly.py --viewers-only` after editing the reader template. This checks the source STL and PDF hashes and compares the inventory to the assembly manifest before embedding the downloads. Run the full assembly build after a geometry, hardware or step change. Run `python action_generate_readmes.py` to refresh the plate links. The Pages workflow publishes the online guides. Override the hosted address with `OOBB_ASSEMBLY_VIEWER_BASE` when deploying a mirror.

The 10 × 3 mm magnet is listed by its dimensions because no verified OOMP hardware record was found; the generated guide does not assign it an invented OOMP link. Indexed links are generated locally. Live redirects must be verified after deployment.

Run `python presentation/scripts/verify_viewers.py --browser` with Playwright Chromium to check every published guide and both downloads offline. Omit `--browser` for the inventory, file, page and link checks alone.
