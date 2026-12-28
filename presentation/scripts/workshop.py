"""Blender Cycles workshop still. Model coordinates and dimensions are in mm."""
import json
import math
from pathlib import Path
import sys

import bpy
from mathutils import Vector

stage = Path(sys.argv[-1])
job = json.loads((stage/"scene.json").read_text())
out = Path(job["output"])
d = job["geometry"]
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.unit_settings.system = "METRIC"
scene.unit_settings.scale_length = 0.001
scene.unit_settings.length_unit = "MILLIMETERS"
scene.render.engine = "CYCLES"
scene.cycles.samples = 8 if job["preview"] else 80
scene.cycles.use_denoising = True
scene.cycles.max_bounces = 7
scene.cycles.sample_clamp_indirect = 4
try:
    prefs = bpy.context.preferences.addons["cycles"].preferences
    prefs.compute_device_type = "OPTIX"
    prefs.get_devices()
    for dev in prefs.devices:
        dev.use = dev.type == "OPTIX"
    if any(dev.use for dev in prefs.devices):
        scene.cycles.device = "GPU"
except (TypeError, RuntimeError, KeyError):
    pass
scene.render.resolution_x, scene.render.resolution_y = 2400, 1600
scene.render.resolution_percentage = 40 if job["preview"] else 100
scene.render.image_settings.file_format = "JPEG"
scene.render.image_settings.quality = 97
scene.view_settings.view_transform = "AgX"
scene.view_settings.look = "AgX - Medium High Contrast"
scene.world = bpy.data.worlds.new("Workshop skylight")
scene.world.use_nodes = True
scene.world.node_tree.nodes.get("Background").inputs["Color"].default_value = (.49,.55,.65,1)
scene.world.node_tree.nodes.get("Background").inputs["Strength"].default_value = .52


def group(name):
    global collection
    collection = bpy.data.collections.new(name)
    scene.collection.children.link(collection)


def surface(name, rgb, metal=0, rough=.4):
    mat = bpy.data.materials.new(name)
    mat.diffuse_color = (*rgb, 1)
    mat.use_nodes = True
    bsdf = mat.node_tree.nodes.get("Principled BSDF")
    for key, value in (("Base Color",(*rgb,1)), ("Roughness",rough), ("Metallic",metal)):
        bsdf.inputs[key].default_value = value
    return mat


def grain(mat, scale, strength, distance, colors=None):
    nodes, links = mat.node_tree.nodes, mat.node_tree.links
    coords = nodes.new("ShaderNodeTexCoord")
    mult = nodes.new("ShaderNodeVectorMath")
    mult.operation = "MULTIPLY"
    mult.inputs[1].default_value = scale
    noise = nodes.new("ShaderNodeTexNoise")
    noise.inputs["Scale"].default_value = 1
    noise.inputs["Detail"].default_value = 5
    links.new(coords.outputs["Object"], mult.inputs[0])
    links.new(mult.outputs[0], noise.inputs["Vector"])
    bump = nodes.new("ShaderNodeBump")
    bump.inputs["Strength"].default_value = strength
    bump.inputs["Distance"].default_value = distance
    bsdf = nodes.get("Principled BSDF")
    links.new(noise.outputs["Fac"], bump.inputs["Height"])
    links.new(bump.outputs["Normal"], bsdf.inputs["Normal"])
    if colors:
        ramp = nodes.new("ShaderNodeValToRGB")
        for stop, value, rgb in zip(ramp.color_ramp.elements,(.2,.8),colors):
            stop.position, stop.color = value, (*rgb,1)
        links.new(noise.outputs["Fac"],ramp.inputs[0])
        links.new(ramp.outputs["Color"],bsdf.inputs["Base Color"])


teal, black, steel, yellow = [surface(k, job["palette"][k]["linear"],job["palette"][k]["metallic"],
                                     job["palette"][k]["roughness"]) for k in ("teal","black","steel","yellow")]
brass = surface("Brushed brass",(.83,.45,.13),.88,.29)
dark = surface("Oxide steel",(.074,.094,.115),.83,.31)
wood = surface("Oiled maple",(.7,.57,.43),rough=.52)
grain(wood,(.013,.43,.18),.23,.12,[(.42,.255,.14),(.88,.715,.51)])
grain(teal,(4,4,7),.13,.038)
grain(black,(4,4,4),.24,.064)
grain(brass,(1.8,.03,.03),.12,.018)


def place(obj,name,mat):
    obj.name = name
    for owner in list(obj.users_collection):
        owner.objects.unlink(obj)
    collection.objects.link(obj)
    if mat:
        obj.data.materials.append(mat)
    return obj


def edge(obj, width):
    if width:
        mod = obj.modifiers.new("Edge highlight","BEVEL")
        mod.width, mod.segments = width, 4
        mod.harden_normals = True
        obj.modifiers.new("Face normals","WEIGHTED_NORMAL")
    return obj


def cylinder(name, mat, loc, r, h, sides=80, axis=False, rim=0):
    bpy.ops.mesh.primitive_cylinder_add(vertices=sides, radius=r, depth=h, location=loc,
                                       rotation=(0,math.pi/2 if axis else 0,0))
    return edge(place(bpy.context.object,name,mat),rim)


def box(name, mat, loc, size):
    bpy.ops.mesh.primitive_cube_add(size=1, location=loc)
    obj = place(bpy.context.object,name,mat)
    obj.dimensions = size
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    return obj


def cut(obj, tool):
    mod = obj.modifiers.new("Bore","BOOLEAN")
    mod.operation = "DIFFERENCE"
    mod.object = tool
    bpy.context.view_layer.objects.active = obj
    bpy.ops.object.modifier_apply(modifier=mod.name)
    bpy.data.objects.remove(tool,do_unlink=True)
    return obj


def ring(name, mat, loc, r, bore, h, n=80, axis=False):
    obj = cylinder(name,mat,loc,r,h,n,axis)
    cut(obj,cylinder("Cut",None,loc,bore,h+2,axis=axis))
    return edge(obj,min(.14,h/4))


def model(code,x,y,z,finish,angle=0):
    file = Path(__file__).resolve().parents[2]/"showcase"/"models"/(code+".glb")
    old = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=str(file))
    imported = set(bpy.data.objects)-old
    nodes = [obj for obj in imported if obj.type=="MESH"]
    if len(nodes)!=1:
        raise ValueError(file)
    obj = nodes[0]
    transform = obj.matrix_world.copy()
    obj.parent = None
    obj.matrix_world = transform
    for other in imported-{obj}:
        bpy.data.objects.remove(other,do_unlink=True)
    obj.data.materials.clear()
    place(obj,code,finish)
    obj.location = (x,y,z)
    # glTF objects use quaternions. Activate Euler angles before turning the
    # underside retaining nuts to match the rotated hexes in the strip.
    obj.rotation_mode = "XYZ"
    obj.rotation_euler.z += angle
    obj["source"] = file.name
    if not 2 <= max(obj.dimensions) <= 45:
        raise ValueError(f"Check OOMP scale for {file}")


def bolt(x,y,z,length,finish):
    model("washer6",x,y,z,steel)
    model("bolt"+str(length),x,y,z+1.6-length,finish)


def printed(file, name, finish, loc):
    bpy.ops.wm.stl_import(filepath=str(file))
    obj = place(bpy.context.object,name,finish)
    obj["source_part"] = job["identity"]
    obj["mesh"] = Path(file).name
    obj.location = loc
    bpy.ops.object.shade_smooth_by_angle(angle=.48)


for index, rail in enumerate(job["rails"], 1):
    group(f"0{index}  •  Strip and hardware")
    for role in ("base","face"):
        printed(stage/f"{role}.stl","Production "+role,teal,(rail,0,0))
    # M6 flats run along X. The underside M3 pockets on these strips turn 90°.
    for x,y in d["nuts"]:
        model("nut6",rail+x,y,3.6,steel)
    for x,y in d["fasteners"]:
        model("nut3",rail+x,y,.05,steel,math.pi/2)
        model("cs12",rail+x,y,0,steel)
    for x,y in d["mounts"]:
        bolt(rail+x,y,12,25,steel)

group("03  •  Split saddles and workpiece")
ring("Hollow brass tube",brass,(0,0,24),8,6.6,150,128,True)
for x in job["rails"]:
    for z in (17.85,30.15):
        jaw = box("Split saddle",black,(x,0,z),(14,43,11.7))
        cut(jaw,cylinder("Cradle",None,(x,0,24),8,20,axis=True))
        for y in (-15,15):
            cut(jaw,cylinder("Mounting hole",None,(x,y,z),3.25,18))
        edge(jaw,.78)
    for y in (-15,15):
        bolt(x,y,36,35,dark)
    edge(box("Registration mark",yellow,(x,-21.55,30.15),(4,.12,1.35)),.05)

group("04  •  Five nut bases before separation")
for i in range(job["copies"]):
    label, finish = ("PETG",black) if i%2 else ("PLA",teal)
    printed(job["stack"],f"Base {i+1} • {label}",finish,(-99,-16,i*d["base_depth"]))

group("05  •  Maple worktop")
bench = box("Maple worktop",wood,(0,0,-20),(1000,800,40))
for rail in job["rails"]:
    for x,y in d["mounts"]:
        cut(bench,cylinder("Pilot",None,(rail+x,y,-10),3.1,22))
for x,y,angle in [(-64,-35,.1),(-70,-48,.6),(-58,-51,.38)]:
    model("nut6",x,y,0,steel,angle)

group("06  •  Camera and lights")


def aim(obj,target):
    obj.rotation_euler = (Vector(target)-obj.location).to_track_quat("-Z","Y").to_euler()


for name,loc,size,power,tint in [
        ("Window",(-85,-95,186),145,395000,(1,.94,.84)),
        ("Soft fill",(155,-35,106),120,150000,(.78,.9,1)),
        ("Rim strip",(-30,125,108),100,345000,(1,.96,.87))]:
    light = bpy.data.lights.new(name,"AREA")
    light.energy, light.color, light.size = power,tint,size
    if name=="Rim strip":
        light.shape, light.size_y = "RECTANGLE",28
    obj = bpy.data.objects.new(name,light)
    collection.objects.link(obj)
    obj.location = loc
    aim(obj,(0,0,8))
cam = bpy.data.objects.new("Workshop overview",bpy.data.cameras.new("Fixture camera"))
collection.objects.link(cam)
cam.location = (82,-246,255)
aim(cam,(-26,-1,16))
cam.data.type = "ORTHO"
cam.data.ortho_scale = 265
cam.data.clip_end = 1500
scene.camera = cam
scene.render.filepath = "//working.jpg"
for area in bpy.context.screen.areas:
    if area.type=="VIEW_3D":
        area.spaces.active.region_3d.view_perspective = "CAMERA"
        area.spaces.active.clip_end = 3000
bpy.context.preferences.filepaths.save_version = 0
if not job["preview"]:
    bpy.ops.wm.save_as_mainfile(filepath=str(out/"working.blend"),compress=True)
scene.render.filepath = str(out/"working.jpg")
bpy.ops.render.render(write_still=True)
