"""Discover one project_base definition for each complete plate."""
from pathlib import Path
from part_details import load_definitions, definition_id
from oomp_populate_helper import build_oomp_id, write_extras
import working_cad

ROOT = Path(__file__).resolve().parent


def apply_taxonomy(option):
    from plate_layout import layout
    geometry = layout(**option)
    option["assembly_depth"] = geometry["assembly_depth"]
    option["depth"] = geometry["base_depth"]
    option["item_specific"] = f"captive_nut_{option['radius_name']}_{option['variant']}"
    values = ["oobb", "part", "plate", option["item_specific"],
              f"{option['width']}_width", f"{option['height']}_height",
              f"{option['assembly_depth']}_assembly_depth", option["piece"], f"{option['depth']}_depth"]
    option.update({f"taxonomy_{i}": value for i, value in enumerate(values, 1)})
    option["oobb_details"] = {key: option[key] for key in
        ("width", "height", "depth", "assembly_depth", "radius_name", "variant", "piece")}
    option["oobb_details"].update(oobb_type="plate", oobb_name=option["item_specific"],
                                  run_scad=True, run_solidcraft=False)


def plate(width, height, radius_name, variant="basic", **kwargs):
    """Create a new, editable source record from one plate declaration."""
    kwargs.setdefault("stack_copies",5 if width == 1 else 0)
    kwargs.setdefault("stack_slots",[2,4])
    kwargs.setdefault("bridge_layer_mm",0.2)
    from plate_layout import layout
    order = kwargs.get("catalogue_order")
    option = dict(width=width, height=height, radius_name=radius_name.lower(),
                  variant=variant.lower(), piece="pair")
    apply_taxonomy(option)
    option.pop("oobb_details")
    d = layout(**option)
    from working_3mf import face_plate_number
    face_plate = face_plate_number(d)
    pieces = []
    pieces.append(dict(index=1, role="base", name="Printed base", plate=1))
    pieces.append(dict(index=2, role="face", name="Printed face", plate=face_plate))
    option.update(oobb_type="plate", run_scad=True, run_solidcraft=False,
                  pitch_mm=d["pitch"], face_depth_mm=d["face_depth"], plan_radius_mm=d["plan_radius"],
                  face_top_radius_mm=d["face_top_radius"], material="PLA", printed_pieces=pieces,
                  helpers={"blender":"blender/printed", "material":"material/printed_pla"},
                  fit="OOBB 3dpr allowances. Physical fit untested.",
                  reference="Project brief and existing captive-nut plate recipe.")
    if order is not None:
        option["catalogue_order"] = order
    if d["mounts"]:
        option.update(mount_size="m6", reference="Variety B brief. Four plain through-holes at the outer 15 mm grid corners.")
    if d["magnets"]:
        option.update(magnet_floor_mm=d["magnet_floor"], magnet_diameter_mm=10, magnet_height_mm=3)
    if width == 1:
        option["reference"]="One-wide strip with a single row of working nuts and removable face."
    if kwargs["stack_copies"]:
        option.update(stack_copies=kwargs["stack_copies"], stack_slots=kwargs["stack_slots"],
                      bridge_layer_mm=kwargs["bridge_layer_mm"])
    return option


def catalogue(**kwargs):
    root = Path(kwargs.get("root", ROOT))
    options = []
    for source in load_definitions(root):
        identity = definition_id(source)
        option = {k:v for k,v in source.items() if k != "oobb_details"}
        option.update(source.get("oobb_details", {}))
        if option.get("piece") != "pair" or option.get("run_solidcraft") is not False:
            raise ValueError(f"Expected an OpenSCAD plate pair for {identity}")
        pieces = option["printed_pieces"]
        if [(p["index"], p["role"]) for p in pieces] != [(1,"base"), (2,"face")]:
            raise ValueError(f"Expected stable base and face indices for {identity}")
        apply_taxonomy(option)
        if identity != definition_id(option) or any(option[k] != source[k] for k in ("assembly_depth","depth","piece")):
            raise ValueError(f"Dimensions do not match {identity}")
        option["oobb_details"].update({k:v for k,v in option.items() if k != "oobb_details"})
        working_cad.validate(option["oobb_details"])
        options.append(option)
    return sorted(options, key=lambda item: item.get("catalogue_order", float("inf")))


def main(**kwargs):
    options = catalogue(**kwargs)
    part_filter = kwargs.get("filter", "")
    extras = [option for option in options if part_filter in build_oomp_id(option)]
    import working_oomp_populate_extra_detail
    working_oomp_populate_extra_detail.main(extras=extras)
    write_extras(extras)


if __name__ == "__main__":
    main()
