"""One line per assembly; base and face share one printable file."""
import copy
from oomp_populate_helper import build_oomp_id, write_extras


def plate(width, height, radius_name, variant="basic"):
    return dict(width=width, height=height, radius_name=radius_name, variant=variant)


ASSEMBLIES = []
ASSEMBLIES.append(plate(3, 3, "m6", "basic"))
ASSEMBLIES.append(plate(3, 3, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(3, 3, "m3", "basic"))
ASSEMBLIES.append(plate(3, 3, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(5, 5, "m6", "basic"))
ASSEMBLIES.append(plate(5, 5, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(5, 5, "m3", "basic"))
ASSEMBLIES.append(plate(5, 5, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(6, 6, "m6", "basic"))
ASSEMBLIES.append(plate(6, 6, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(6, 6, "m3", "basic"))
ASSEMBLIES.append(plate(6, 6, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(7, 7, "m6", "basic"))
ASSEMBLIES.append(plate(7, 7, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(7, 7, "m3", "basic"))
ASSEMBLIES.append(plate(7, 7, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(8, 8, "m6", "basic"))
ASSEMBLIES.append(plate(8, 8, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(8, 8, "m3", "basic"))
ASSEMBLIES.append(plate(8, 8, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(9, 9, "m6", "basic"))
ASSEMBLIES.append(plate(9, 9, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(9, 9, "m3", "basic"))
ASSEMBLIES.append(plate(9, 9, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(10, 10, "m6", "basic"))
ASSEMBLIES.append(plate(10, 10, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(10, 10, "m3", "basic"))
ASSEMBLIES.append(plate(10, 10, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(11, 11, "m6", "basic"))
ASSEMBLIES.append(plate(11, 11, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(11, 11, "m3", "basic"))
ASSEMBLIES.append(plate(11, 11, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(12, 12, "m6", "basic"))
ASSEMBLIES.append(plate(12, 12, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(12, 12, "m3", "basic"))
ASSEMBLIES.append(plate(12, 12, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(13, 13, "m6", "basic"))
ASSEMBLIES.append(plate(13, 13, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(13, 13, "m3", "basic"))
ASSEMBLIES.append(plate(13, 13, "m3", "magnet_corner"))
ASSEMBLIES.append(plate(15, 7, "m6", "basic"))
ASSEMBLIES.append(plate(15, 7, "m6", "magnet_corner"))
ASSEMBLIES.append(plate(15, 7, "m3", "basic"))
ASSEMBLIES.append(plate(15, 7, "m3", "magnet_corner"))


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


def catalogue():
    options = []
    for assembly in ASSEMBLIES:
        option = dict(copy.deepcopy(assembly), piece="pair")
        apply_taxonomy(option)
        options.append(option)
    return options


def main(**kwargs):
    options = catalogue()
    part_filter = kwargs.get("filter", "")
    extras = [option for option in options if part_filter in build_oomp_id(option)]
    import working_oomp_populate_extra_detail
    working_oomp_populate_extra_detail.main(extras=extras)
    write_extras(extras)


if __name__ == "__main__":
    main()
