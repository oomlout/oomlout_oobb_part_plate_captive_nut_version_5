"""Assemble the selected production pair and render the workshop example."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

import trimesh
import numpy as np
import yaml
from helper.blender.pipeline import material
from plate_layout import layout
from render_plates import find_blender
from working_oomp_populate import catalogue, definition_id

ROOT = Path(__file__).resolve().parent


def main(**kwargs):
    selected = kwargs.get("filter", "")
    preview = kwargs.get("preview", False)
    rail_spacing = kwargs.get("rail_spacing", 75)
    design, = [d for d in catalogue() if d.get("main_scene")]
    identity = definition_id(design)
    if selected not in identity:
        return
    folder = ROOT/"parts"/identity
    part = yaml.safe_load((folder/"working.yaml").read_bytes())
    d = layout(**part["oobb_details"])
    if (d["radius_name"], d["width"], d["height"], len(d["mounts"])) != ("m6", 1, 9, 2):
        raise ValueError("The tube fixture requires two 1 × 9 variety B M6 strips")
    if not {(0, -15), (0, 15)}.issubset(d["nuts"]) or (d["base_depth"], d["face_depth"]) != (9, 3):
        raise ValueError("Check saddle bolt centres and grip length")
    if not 15 <= rail_spacing <= 130 or rail_spacing % d["pitch"]:
        raise ValueError("Space the saddles on the grid and within the tube ends")
    if (design["stack_copies"], design["stack_slots"]) != (5, [2, 4]):
        raise ValueError("Check the featured PLA/PETG stack settings")
    stack = folder/"3dpr_base_bridge.stl"
    mesh = trimesh.load_mesh(stack)
    if not mesh.is_volume or not np.allclose(mesh.bounds, [[-7,-67,0], [7,67,9]]):
        raise ValueError("Check the stacked base mesh and print orientation")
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
                   rails=[-rail_spacing/2, rail_spacing/2], stack=str(stack),
                   copies=design["stack_copies"],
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
