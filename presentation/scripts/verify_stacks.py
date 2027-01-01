"""Check stacked projects against the exported plates and Bambu Studio results."""
from pathlib import Path
from xml.etree import ElementTree as ET
from zipfile import ZipFile
import json
import sys

import numpy as np
from scipy.spatial import ConvexHull
import trimesh
import yaml

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from working_layered import digest
from working_3mf import orient, print_angle, printer_limits
from plate_layout import layout
from project_summary import production_layout, core


def check_face(folder, mesh, d, layer):
    """Check the support perimeter independently of the holes and countersinks."""
    depth = d["face_depth"]
    regular = trimesh.load_mesh(folder/"3dpr_face.stl")

    def perimeter(solid, z):
        xy = solid.vertices[np.isclose(solid.vertices[:,2], z),:2]
        return set(map(tuple, xy[ConvexHull(xy).vertices].round(4)))

    footprint = perimeter(regular, 0)
    assert perimeter(mesh, 0) == perimeter(mesh, depth) == footprint, folder
    # Both versions have the same plan corners. Only the regular one rolls in.
    inset = d["face_top_radius"]
    assert np.allclose(np.ptp(list(perimeter(regular, depth)), axis=0),
                       regular.extents[:2] - 2*inset), folder
    probes = []
    expected = []
    for x,y in d["holes"] + d["mounts"]:
        probes.extend([[x,y,.1], [x,y,depth-.1]])
        expected.extend([False, False])
    for x,y in d["fasteners"]:
        # Check both ends of the first chord, both sides of the square,
        # then the round shank and flush head seat. Include offset screws.
        for sign in (-1,1):
            for z,slot,square in ((.5*layer,False,False),(1.5*layer,True,False),(2.5*layer,True,True)):
                probes.extend([[x,y,z], [x+sign*3.45,y,z], [x+sign*3.8,y,z],
                               [x,y+sign*2.1,z], [x+sign*1.5,y+1.5,z]])
                expected.extend([False,slot,True,True,square])
            probes.extend([[x+sign*2.5,y,1], [x+sign*3.3,y,depth-.1]])
            expected.extend([True,False])
    assert mesh.contains(np.asarray(probes)).tolist() == expected, folder


def check_piece(folder, d, role, options, require_slice):
    record = json.loads((folder/f"layered_{role}.json").read_bytes())
    kit, source = folder/record["file"],folder/record["source"]
    assert digest(kit)==record["sha256"] and digest(source)==record["source_sha256"],kit
    count = options["stack_copies"]
    depth = d[role+"_depth"]
    slots = [options["stack_slots"][i%2] for i in range(count)]
    assert record["slots"]==slots and record["copies"]==count
    assert record["height_mm"]==depth*count and record["angle_deg"]==print_angle(d)
    changes = [depth*i for i in range(1,count)]
    assert record["changes_after_mm"]==changes
    layer = options["bridge_layer_mm"]
    if require_slice:
        check=record["slice_validation"]
        assert check["support_free"] and not check["warnings"]
        assert check["layers"]==round(depth*count/layer)
        assert check["tool_changes_z_and_slot"]==[[round(z+layer,3),slot] for z,slot in zip(changes,slots[1:],strict=True)]
    mesh = trimesh.load_mesh(source)
    assert mesh.is_volume and mesh.body_count==1
    assert np.allclose(mesh.extents,[d["width_mm"],d["height_mm"],depth],atol=.001)
    if role=="face":
        assert source.name == "3dpr_face_stack.stl", folder
        assert record["countersink_bridge_steps_mm"] == [layer, 2*layer], folder
        check_face(folder, mesh, d, layer)
    else:
        assert digest(folder/"3dpr_base.scad") in (folder/"3dpr_base_bridge.scad").read_text()
        # The outer ends of the first cut must close on layer two. The square
        # corners close on layer three while the centre always stays open.
        shoulder = 4 if d["radius_name"]=="m6" else 2.45
        corner = 2.7 if d["radius_name"]=="m6" else 1.5
        probes = []
        for x,y in d["nuts"]:
            probes.extend([[x+shoulder,y,layer/2],[x+shoulder,y,1.5*layer],
                           [x+corner,y+corner,1.5*layer],[x+corner,y+corner,2.5*layer],
                           [x,y,2.5*layer],[x+shoulder,y,depth-.1]])
        expected = [False, True, False, True, False, False]*len(d["nuts"])
        assert mesh.contains(np.array(probes)).tolist()==expected,folder
    orient(mesh,record["angle_deg"])
    low, = production_layout([(role,mesh)],*printer_limits())
    with ZipFile(kit) as archive:
        assert archive.testzip() is None
        assert "Metadata/custom_gcode_per_layer.xml" not in archive.namelist()
        config=ET.fromstring(archive.read("Metadata/model_settings.config"))
        obj,=config.findall("object")
        assert len(config.findall("plate"))==1
        assert [int(p.find("metadata[@key='extruder']").get('value')) for p in obj.findall('part')]==slots
        profile=json.loads(archive.read("Metadata/project_settings.config"))
        assert profile["enable_support"]=="0" and profile["enable_prime_tower"]=="1"
        assert [profile["filament_type"][s-1] for s in slots]==[("PLA","PETG")[i%2] for i in range(count)]
        model=ET.fromstring(archive.read("3D/3dmodel.model"))
        item,=model.find(core("build"))
        assert np.allclose(np.fromstring(item.get("transform"),sep=" "),[1,0,0,0,1,0,0,0,1,*low,0])
        resources=model.find(core("resources"))
        parent=resources.find(core("object")+f"[@id='{item.get('objectid')}']")
        pieces=parent.find(core("components"))
        assert len(pieces)==count
        for i,(part,ref) in enumerate(zip(obj.findall("part"),pieces,strict=True)):
            assert part.get("id")==ref.get("objectid")
            body=resources.find(core("object")+f"[@id='{part.get('id')}']").find(core("mesh"))
            xyz=np.asarray([list(node.attrib.values()) for node in body.find(core("vertices"))],dtype=float)
            assert np.allclose(xyz,mesh.vertices-mesh.bounds[0]+[0,0,i*depth],atol=1e-6,rtol=0),kit
            faces=np.asarray([list(node.attrib.values()) for node in body.find(core("triangles"))],dtype=int)
            assert np.array_equal(faces,mesh.faces),kit
    return len(changes)


def main(**kwargs):
    kwargs.setdefault("filter","")
    kwargs.setdefault("require_slice",True)
    projects=changes=0
    for path in sorted(ROOT.glob("config/part_details/*/working.yaml")):
        if kwargs["filter"] not in path.parent.name:
            continue
        options=yaml.safe_load(path.read_bytes())
        folder=ROOT/"parts"/path.parent.name
        if not options.get("stack_copies"):
            assert not list(folder.glob("3dpr_layered_*.3mf")),folder
            continue
        d=layout(**options)
        for role in ("base","face"):
            changes+=check_piece(folder,d,role,options,kwargs["require_slice"])
            projects+=1
        print("PASS",folder.name,flush=True)
    assert projects
    print(f"Verified {projects} separate projects and {changes} material changes")


if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter",default="")
    parser.add_argument("--geometry-only",dest="require_slice",action="store_false")
    main(**vars(parser.parse_args()))
