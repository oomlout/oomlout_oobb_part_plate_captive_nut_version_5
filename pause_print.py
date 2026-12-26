"""Additional assembled, pause-to-insert-nuts format; existing exports are read-only."""
import filecmp
from pathlib import Path
import shutil
from threading import RLock

_SOURCE_LOCK = RLock()

from plate_layout import layout


def filename(part):
    data = layout(**part["oobb_details"])
    return f"3dpr_pause_print_at{data['base_depth']:g}mm"


def assembled_source(part):
    """Draw the assembled recipe without any joining hardware."""
    if part.get("piece") != "pair":
        raise ValueError("Pause-print export requires a combined base/face definition")
    import tempfile
    import oobb
    from scad_sources import inline_rim
    from working_scad import draw_plate

    d = layout(**part["oobb_details"], joining=False)
    # OOBB/SolidPython have global import/render state; mesh exports may run
    # concurrently, but recipe expansion and SCAD serialization must not.
    with _SOURCE_LOCK:
        thing = {"components": [], "components_objects": [], "components_string": []}
        request = dict(part["oobb_details"], piece="assembled", mode="3dpr")
        draw_plate(thing, oobb, **request)
        build = Path(__file__).resolve().parent / "build"
        build.mkdir(exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="pause-source-", dir=build) as temporary:
            path = Path(temporary) / "assembled.scad"
            oobb.opsc_make_object(str(path), thing["components"], mode="3dpr",
                                  save_type="none", resolution=100, overwrite=True)
            source = inline_rim(path)
    inserts = "working nuts and magnets" if d["magnets"] else "working nuts"
    return (f"// Finish the base through Z={d['base_depth']:g} mm; pause before the first layer above it.\n"
            f"// Insert the {inserts}, then resume. Set the pause in your slicer.\n"
            "// One-piece version: no joining screws, countersinks or underside joining-nut pockets.\n"
            + source)


def export(part, folder):
    """Create only pause-print SCAD, STL and their own export manifest."""
    from render_plates import mesh_source

    folder = Path(folder)
    source = assembled_source(part)
    stem = "3dpr_pause"
    target = folder / f"{stem}.scad"
    if not target.exists() or target.read_text(encoding="utf-8") != source:
        target.write_text(source, encoding="utf-8")
    mesh = mesh_source(part, folder, stem)
    # Keep the existing height-labelled downloads in sync during migration.
    legacy = filename(part)
    if (folder / f"{legacy}.stl").exists():
        for suffix in (".scad", ".stl"):
            original, alias = folder / f"{stem}{suffix}", folder / f"{legacy}{suffix}"
            if not alias.exists() or not filecmp.cmp(original, alias, shallow=False):
                shutil.copyfile(original, alias)
        mesh_source(part, folder, legacy)
    return mesh
