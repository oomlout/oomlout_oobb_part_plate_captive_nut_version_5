"""Material stacks based on the wire-organizer tray and storage drawer projects.

A Bambu object owns all five volumes. They share XY and touch at the exact
copy boundaries. The base gets its own two-layer bridge-start geometry.
Stacked faces have vertical sides and bridge steps over the countersinks below.
"""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory
from xml.etree import ElementTree as ET
from zipfile import ZipFile

import numpy as np
import trimesh
import yaml

from plate_layout import layout
from working_3mf import TEMPLATE, orient, print_angle, records
from project_summary import SummaryPlate, core, geometry, member, write_summary


def digest(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()


def bridge_source(d, layer):
    """Leave straight chords over the nut below, then a square, then the bore."""
    import oobb
    size = d["radius_name"]
    bore = 2*oobb.gv("hole_radius_"+size, "3dpr")
    span = math.ceil(20*oobb.gv("nut_radius_"+size, "3dpr"))/10
    return f"""// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = {layer:g};
bore = {bore:g};
span = {span:g};
centres = {json.dumps(d["nuts"])};
module base() {{
    include <3dpr_base.scad>
}}
difference() {{
    base();
    for (p=centres) translate([p[0],p[1],-0.01]) {{
        translate([-span/2,-bore/2,0]) cube([span,bore,layer+0.01]);
        translate([-bore/2,-bore/2,0]) cube([bore,bore,2*layer+0.01]);
    }}
}}
"""


def bridged_base(folder, d, layer):
    from render_plates import mesh_source
    stem = "3dpr_base_bridge"
    path = folder / (stem+".scad")
    # The exporter hashes this file. Include changes to the underlying CAD
    # in that key even when all the working hole centres stay the same.
    text = "// Base SHA256 "+digest(folder/"3dpr_base.scad")+"\n"+bridge_source(d,layer)
    if not path.exists() or path.read_text(encoding="utf8") != text:
        path.write_text(text, encoding="utf8")
    return mesh_source({},folder,stem)


def stack_archive(target, mesh, title, depth, slots, level):
    """Start with one valid P1S plate so thumbnails and project metadata match."""
    name = f"{len(slots)} high - {title}"
    with TemporaryDirectory() as tmp:
        single = Path(tmp)/"single.3mf"
        write_summary(plates=[SummaryPlate("",name,[(title,mesh)],[],"",filaments=[slots[0]],keep_layout=True)],
                      template=TEMPLATE, output=single, title=name)
        with ZipFile(single) as z:
            data = {k:z.read(k) for k in z.namelist()}
    model_key = "3D/3dmodel.model"
    config_key = "Metadata/model_settings.config"
    profile_key = "Metadata/project_settings.config"
    profile = json.loads(data[profile_key])
    if any(float(profile[key]) != level for key in ("layer_height","initial_layer_print_height")):
        raise ValueError("Match bridge steps to the P1S first and regular layer heights")
    if not math.isclose(depth/level, round(depth/level)) or depth*len(slots)>float(profile["printable_height"]):
        raise ValueError("Copy heights must fit the printer and use complete layers")
    for i,slot in enumerate(slots):
        if slot<1 or profile["filament_type"][slot-1] != ("PLA","PETG")[i%2]:
            raise ValueError("Expected alternating PLA and PETG slots")
    profile.update(enable_prime_tower="1", wipe_tower_x=["197"],wipe_tower_y=["165"],
                   enable_support="0",flush_into_infill="0",flush_into_objects="0",brim_type="no_brim")
    model = ET.fromstring(data[model_key])
    model.set("xmlns:BambuStudio","http://schemas.bambulab.com/package/2021")
    config = ET.fromstring(data[config_key])
    resources = model.find(core("resources"))
    resources.clear()
    item = model.find(core("build")).find(core("item"))
    obj = config.find("object")
    obj.remove(obj.find("part"))
    obj.find("metadata[@face_count]").set("face_count",str(len(slots)*len(mesh.faces)))
    oid = str(len(slots)+1)
    obj.set("id",oid)
    item.set("objectid",oid)
    config.find("plate/model_instance/metadata[@key='object_id']").set("value",oid)
    components = ET.Element(core("components"))
    for index,slot in enumerate(slots):
        key = str(index+1)
        label = f"{index+1} - {title} - {profile['filament_type'][slot-1]}"
        volume = mesh.copy().apply_translation(-mesh.bounds[0]+[0,0,index*depth])
        ET.SubElement(resources,core("object"),id=key,type="model").append(geometry(volume))
        ET.SubElement(components,core("component"),objectid=key)
        part = ET.SubElement(obj,"part",id=key,subtype="normal_part")
        ET.SubElement(part,"metadata",key="name",value=label)
        ET.SubElement(part,"metadata",key="extruder",value=str(slot))
        ET.SubElement(part,"metadata",key="matrix",value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1")
        ET.SubElement(part,"mesh_stat",face_count=str(len(volume.faces)),edges_fixed="0",
                      degenerate_facets="0",facets_removed="0",facets_reversed="0",backwards_edges="0")
    ET.SubElement(resources,core("object"),id=oid,type="model",name=name).append(components)
    data[model_key] = ET.tostring(model, encoding="utf-8",xml_declaration=True)
    data[config_key] = ET.tostring(config, encoding="utf-8",xml_declaration=True)
    data[profile_key] = json.dumps(profile,indent=2).encode()
    with ZipFile(target,"w") as out:
        for path,contents in data.items():
            out.writestr(member(path),contents)


def validate(kit, slots, depth, level, **kwargs):
    exe = kwargs.get("executable") or os.getenv("BAMBU_STUDIO_EXE") or shutil.which("bambu-studio") or "C:/Program Files/Bambu Studio/bambu-studio.exe"
    with TemporaryDirectory() as tmp:
        scratch = Path(tmp)
        log = scratch/"studio.log"
        with log.open("wb") as stream:
            result = subprocess.run([exe,"--slice","0","--outputdir",tmp,str(kit.resolve())],
                                    cwd=tmp,stdout=stream,stderr=subprocess.STDOUT)
        if result.returncode:
            raise RuntimeError(f"{kit}: {log.read_bytes()[-1800:].decode(errors='replace')}")
        data = json.loads((scratch/"result.json").read_bytes())
        plate, = data["sliced_plates"]
        used = {f["id"] for f in plate["filaments"] if f["main_used_g"]>0}
        if data["return_code"] or used!=set(slots) or plate["warning_message"] or len(plate["objects"])!=1:
            raise ValueError(f"Inspect {kit}: {plate['warning_message']} {used}")
        z = 0
        active = None
        changes = []
        layers = {}
        with (scratch/"plate_1.gcode").open(encoding="utf8",errors="replace") as gcode:
            for line in gcode:
                if line.startswith("; Z_HEIGHT: "):
                    z = float(line.split()[-1])
                    layers[z] = active
                elif line.startswith("; FEATURE: Support") or line.strip()=="M400 U1":
                    raise ValueError(f"Unexpected support or pause at {z} mm")
                elif line.startswith("M620 S") and active is None and line.split()[1] in ("S0A","S1A","S2A","S3A"):
                    active = int(line.split()[1][1])+1
                elif z and line.strip() in ("T0","T1","T2","T3"):
                    active = int(line[1])+1
                    changes.append([z,active])
                    layers[z] = active
        expected = [[round(i*depth+level,3),slot] for i,slot in enumerate(slots) if i]
        if changes!=expected or len(layers)!=round(len(slots)*depth/level) or max(layers)!=len(slots)*depth:
            raise ValueError(f"Check layer count and swaps in {kit}: {len(layers)} {changes}")
        for height,slot in layers.items():
            if slot != slots[int((height-.001)//depth)]:
                raise ValueError(f"Unexpected material at {height} in {kit}")
        return dict(tool_changes_z_and_slot=changes, layers=len(layers),support_free=True,warnings=plate["warning_message"])


def publish(folder, details, **kwargs):
    kwargs.setdefault("slice_profiles",False)
    kwargs.setdefault("role","both")
    count = details.get("stack_copies",0)
    if not count:
        return
    if type(count) is not int or count < 2:
        raise ValueError("Specify at least two whole stack copies")
    pair = details.get("stack_slots",[2,4])
    if len(pair)!=2:
        raise ValueError("Specify one PLA slot and one PETG slot")
    slots = [pair[i%2] for i in range(count)]
    level = details.get("bridge_layer_mm",0.2)
    d = layout(**details)
    angle = print_angle(d)
    for role in ("base","face"):
        if kwargs["role"] not in ("both",role):
            continue
        if role=="base":
            source = bridged_base(folder,d,level)
        else:
            from working_scad import export_piece
            source = export_piece(folder,details,"face","3dpr_face_stack",stack_face=True)
        mesh = orient(trimesh.load_mesh(source),angle)
        depth = d[role+"_depth"]
        if not mesh.is_volume or mesh.body_count!=1 or not np.allclose(mesh.bounds[:,2],[0,depth]):
            raise ValueError(f"Invalid {role} solid in {folder}")
        filename = f"3dpr_layered_{role}.3mf"
        report = folder/f"layered_{role}.json"
        old = json.loads(report.read_bytes()) if report.exists() else {}
        label = f"{d['radius_name'].upper()} {d['width']}x{d['height']} {d['variant']} {role}"
        with TemporaryDirectory(dir=folder) as tmp:
            target = Path(tmp)/filename
            stack_archive(target,mesh,label,depth,slots,level)
            record = dict(file=filename,sha256=digest(target),source=source.name,source_sha256=digest(source),
                          copies=count,slots=slots,copy_mm=depth,height_mm=count*depth,angle_deg=angle,
                          changes_after_mm=[i*depth for i in range(1,count)])
            if role=="face":
                record["countersink_bridge_steps_mm"] = [level, 2*level]
            if kwargs["slice_profiles"]:
                record["slice_validation"] = validate(target,slots,depth,level,**kwargs)
            elif old.get("sha256")==record["sha256"] and "slice_validation" in old:
                record["slice_validation"] = old["slice_validation"]
            target.replace(folder/filename)
            (Path(tmp)/report.name).write_text(json.dumps(record,indent=2)+"\n",encoding="utf8")
            (Path(tmp)/report.name).replace(report)
        print("Published",folder.name,filename,flush=True)


def main(**kwargs):
    kwargs.setdefault("filter","")
    kwargs.setdefault("slice_profiles",False)
    for folder, record in records(kwargs["filter"]):
        publish(folder,record["oobb_details"],**kwargs)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter",default="")
    parser.add_argument("--role",choices=("base","face","both"),default="both")
    parser.add_argument("--slice",action="store_true",dest="slice_profiles")
    main(**vars(parser.parse_args()))
