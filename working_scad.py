import copy
import yaml
import os

def main(**kwargs):
    make_scad(**kwargs)

def make_scad(**kwargs):
    import scad_help
    typ = scad_help.get_typ(**kwargs)
    oomp_mode = "project"
    #oomp_mode = "oobb"
    filt = ""
    build_variables = scad_help.get_build_variables(typ, filter=filt)
    if True:
        kwargs.setdefault("filter", build_variables["filter"])
        kwargs.setdefault("save_type", build_variables["save_type"])
        kwargs.setdefault("navigation", build_variables["navigation"])
        kwargs.setdefault("overwrite", build_variables["overwrite"])
        kwargs.setdefault("modes", build_variables["modes"])
        kwargs["oomp_mode"] = oomp_mode
        kwargs["oomp_run"] = build_variables["oomp_run"]
    parts = get_parts(kwargs, oomp_mode)
    
    kwargs["parts"] = parts

    scad_help.make_parts(**kwargs)

    if kwargs["navigation"]:
        oobb_style = False  
        sort = scad_help.get_navigation_sort(oobb_style=oobb_style)
        scad_help.generate_navigation(sort=sort)

def get_parts(kwargs, oomp_mode):
    import working_cad as policy
    parts = []    

    #load parts from parts/folder/working.yaml
    parts_directory = os.path.join(os.path.dirname(__file__), "parts")
    if not os.path.isdir(parts_directory):
        return parts

    for folder in os.listdir(parts_directory):
        folder_path = os.path.join(parts_directory, folder)
        if not os.path.isdir(folder_path):
            continue

        working_yaml_path = os.path.join(folder_path, "working.yaml")
        if not os.path.isfile(working_yaml_path):
            continue

        with open(working_yaml_path, "r", encoding="utf-8") as infile:
            loaded_part = yaml.safe_load(infile)

        if not isinstance(loaded_part, dict):
            continue

        oobb_details = loaded_part.get("oobb_details")
        if not isinstance(oobb_details, dict):
            continue
        if not policy.enabled(oobb_details, "scad"):
            continue

        part = loaded_part

        part_kwargs = copy.deepcopy(kwargs)
        part_kwargs.update(copy.deepcopy(loaded_part.get("kwargs", {})))
        part_kwargs.update(copy.deepcopy(oobb_details))
        # This run's controls take precedence over stale saved build kwargs.
        for key in ("modes", "save_type", "overwrite", "filter", "navigation", "oomp_run", "generate_stl", "generate_png"):
            if key in kwargs:
                part_kwargs[key] = copy.deepcopy(kwargs[key])
        part_kwargs["generate_dxf"] = kwargs.get("generate_dxf", True)
        part_kwargs = policy.geometry_parameters(part_kwargs)
        part["kwargs"] = part_kwargs
        part["oobb_name"] = part.get("oobb_name", oobb_details.get("oobb_name", oobb_details.get("oobb_type", "default")))

        if oomp_mode == "oobb":
            part["kwargs"]["oomp_size"] = part["oobb_name"]

        parts.append(part)


    return parts

def draw_plate(thing, api, **kwargs):
    """Shared recipe: OpenSCAD primitives also drive the native CAD adapter."""
    from plate_layout import layout
    if kwargs.get("piece") == "assembled":
        kwargs = dict(kwargs, joining=False)
    data = layout(**kwargs)
    # Native CAD groups pocket cuts; the local adapter bounds each batch.
    thing["compound_cuts"] = True
    piece = kwargs.get("piece", "base")
    if piece in ("pair", "assembled"):
        for child in ("base", "face"):
            request = dict(kwargs, piece=child, depth=data[f"{child}_depth"])
            pos = list(kwargs.get("pos", [0, 0, 0]))
            if child == "face":
                if piece == "assembled":
                    pos[2] += data["base_depth"]
                else:
                    pos[1] += data["face_offset_y"]
            request["pos"] = pos
            draw_plate(thing, api, **request)
        return thing
    if piece not in ("base", "face"):
        raise ValueError("piece must be base or face")
    depth = data[f"{piece}_depth"]
    if "depth" in kwargs and kwargs["depth"] != depth:
        raise ValueError(f"{piece} depth must be {depth} mm")
    pos = kwargs.get("pos", [0, 0, 0])
    def add(shape, xy=(0, 0), z=0, **parameters):
        api.append_full(thing, shape=shape,
                        pos=[pos[0]+xy[0], pos[1]+xy[1], pos[2]+z], **parameters)
    stack_face = kwargs.get("stack_face", False)
    if piece == "face" and not (kwargs.get("flat_face", False) or stack_face):
        add("oobb_rounded_rectangle_rounded", type="positive",
            size=[data['width_mm'], data['height_mm'], depth], radius=data["plan_radius"],
            radius_top=data['face_top_radius'], radius_bottom=data['face_bottom_radius'])
    else:
        add("oobb_plate", type="positive", width=data["width"], height=data["height"],
            depth=depth, holes=False, r=data["plan_radius"])
    # Fractional OOBB locations retain the M3 half-grid and named array intent.
    for point in data["mounts"]:
        add("oobb_hole", point, -0.01, type="negative", radius_name="m6", depth=depth+0.02)
    for point in data["holes"]:
        add("oobb_hole", point, -0.01, type="negative", radius_name=data["radius_name"], depth=depth+0.02)
    for point in data["fasteners"]:
        add("oobb_hole", point, -0.01, type="negative", radius_name="m3", depth=depth+0.02,
            mode="laser" if piece == "face" else "all")
    if piece == "face":
        # The head's top is flush with Z=3; retain a cylindrical shaft below.
        # Laser DXFs contain pilot holes only and need countersinking afterward.
        for mode in ([kwargs["mode"]] if kwargs.get("mode") in ("true", "3dpr", "laser") else ("true", "3dpr")):
            if mode == "laser":
                continue
            for point in data["fasteners"]:
                add("oobb_screw_countersunk", point, depth, type="negative", radius_name="m3",
                    depth=depth+0.01, zz="top", hole=True, nut_include=False, overhang=True, mode=mode)
            if stack_face and mode == "3dpr":
                # Bridge the previous face's countersink with straight chords,
                # then a square, then the normal through-hole on layer three.
                layer = kwargs.get("bridge_layer_mm", 0.2)
                span = 2 * api.gv("screw_countersunk_radius_m3", mode)
                bore = 2 * api.gv("hole_radius_m3", mode)
                if not 0 < 2*layer < depth - api.gv("screw_countersunk_height_m3", mode):
                    raise ValueError("Face bridge steps must end below the countersink")
                for point in data["fasteners"]:
                    for width, height in ((span, layer), (bore, 2*layer)):
                        add("oobb_cube_center", point, -0.01, type="negative",
                            size=[width, bore, height+0.01], mode=mode)
    if piece == "base":
        # Explicit per-mode depths avoid the legacy nut primitive reusing the
        # first mode's depth. Nut tops meet the underside of the 3 mm face.
        for mode in ([kwargs["mode"]] if kwargs.get("mode") in ("true", "3dpr", "laser") else ("true", "3dpr", "laser")):
            for point in data["nuts"]:
                nut_depth = api.gv("nut_depth_"+data["radius_name"], mode)
                add("oobb_nut", point, depth, type="negative", radius_name=data["radius_name"],
                    depth=nut_depth, zz="top", overhang=True, mode=mode)
            for point in data["fasteners"]:
                # Turn the long bridge cut across the strip. This leaves a
                # web between the upper M6 pocket and the lower M3 seat.
                orientation = {"rot":[0,0,90]} if data["width"] == 1 and data["radius_name"] == "m6" else {}
                add("oobb_nut", point, type="negative", radius_name="m3",
                    depth=api.gv("nut_depth_m3", mode), zz="bottom", overhang=True, mode=mode, **orientation)
        for point in data["magnets"]:
            add("oobb_hole", point, data["magnet_floor"], type="negative", radius=5,
                depth=data["magnet_pocket_depth"]+0.01)
    return thing


def get_plate(thing, **kwargs):
    import oobb
    return draw_plate(thing, oobb, **kwargs)


def export_piece(folder, details, role, stem, **kwargs):
    """Use the print recipe for standalone pieces and the stack-only flat face."""
    kwargs.setdefault("stack_face", False)
    from plate_layout import layout
    from render_plates import mesh_source
    from scad_sources import inline_rim
    import oobb

    geometry = layout(**details)
    source = folder / f"{stem}.scad"
    # Expand every mode before selecting 3dpr so all nut bridge cutters survive.
    request = dict(details, piece=role, depth=geometry[f"{role}_depth"], stack_face=kwargs["stack_face"])
    thing = {"components": [], "components_objects": [], "components_string": []}
    draw_plate(thing, oobb, **request)
    oobb.opsc_make_object(str(source), thing["components"], mode="3dpr",
                          save_type="none", resolution=100, overwrite=True)
    inline_rim(source)
    return mesh_source(details, folder, stem)


def export_pieces(**kwargs):
    """Make independent, editable roles with the same recipe as the print layout."""
    from pathlib import Path

    selected = kwargs.get("filter", "")
    root = Path(kwargs.get("root", Path(__file__).parent))
    for path in sorted((root/"parts").glob("*/working.yaml")):
        if selected not in path.parent.name:
            continue
        part = yaml.safe_load(path.read_bytes())
        details = part["oobb_details"]
        for spec in details["printed_pieces"]:
            role = spec["role"]
            export_piece(path.parent, details, role, f"3dpr_{role}")
        print(f"Standalone pieces for {path.parent.name}", flush=True)


if __name__ == "__main__":
    main()
