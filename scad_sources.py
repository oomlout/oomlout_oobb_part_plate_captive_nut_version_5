"""Inline the project's OOBB rim helper to publish standalone SCAD files."""
from pathlib import Path


def inline_rim(path):
    path = Path(path)
    source = path.read_text(encoding="utf-8")
    for name in ("rounded_face", "oobb_rounded_rectangle_edges"):
        reference = f"use <../scad_reference/{name}.scad>;"
        if reference in source:
            helper = (path.parent.parent / "scad_reference" / f"{name}.scad").read_text(encoding="utf-8")
            source = source.replace(reference, helper)
    if "use <" in source or "include <" in source:
        raise ValueError("Unexpected external SCAD dependency")
    path.write_text(source, encoding="utf-8")
    return source
