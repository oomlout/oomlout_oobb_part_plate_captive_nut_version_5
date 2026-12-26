"""Assemble the selected production pair and render the workshop example."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

import trimesh
import yaml
from helper.blender.pipeline import material
from plate_layout import layout
from render_plates import find_blender
from working_oomp_populate import catalogue, definition_id

ROOT = Path(__file__).resolve().parent


def main(**kwargs):
    selected = kwargs.get("filter", "")
    preview = kwargs.get("preview", False)
    design, = [d for d in catalogue() if d.get("main_scene")]
    identity = definition_id(design)
    if selected not in identity:
        return
    folder = ROOT/"parts"/identity
    part = yaml.safe_load((folder/"working.yaml").read_bytes())
    d = layout(**part["oobb_details"])
    if d["radius_name"] != "m6" or len(d["mounts"]) != 4:
        raise ValueError("The tube fixture requires a variety B M6 plate")
    mounts = [(x,y) for x in (-30,30) for y in (0,30)]
    if not set(mounts).issubset(d["nuts"]):
        raise ValueError("Clamp bolts must engage working nuts")
    source = folder/"3dpr.stl"
    base, face = sorted(trimesh.load_mesh(source).split(), key=lambda m: m.centroid[1])
    face.apply_translation([0,-d["face_offset_y"],d["base_depth"]])
    build = ROOT/"build"
    build.mkdir(exist_ok=True)
    output = build/"scene-preview" if preview else ROOT/"source_file/image_main"
    output.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=build) as temporary:
        stage = Path(temporary)
        base.export(stage/"base.stl")
        face.export(stage/"face.stl")
        job = dict(geometry=d, identity=identity, output=str(output), preview=preview,
                   palette={k:material(k) for k in ("teal","black","steel","yellow")})
        (stage/"scene.json").write_text(json.dumps(job))
        subprocess.run([find_blender(kwargs.get("blender")), "--background","--factory-startup",
                        "--python-exit-code","1","--python",str(ROOT/"presentation/scripts/workshop.py"),
                        "--",str(stage)],check=True)
    if not preview:
        from presentation.scripts.working_image_main import main as crops
        crops(root=ROOT)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview",action="store_true")
    main(**vars(parser.parse_args()))
