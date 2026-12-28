"""Backend-independent dimensions and symmetric captive-nut plate layouts."""
import json
from itertools import combinations, product
from math import ceil, dist

PITCH = 15
FACE_DEPTH = 3
MIN_WALL = 1
MAGNET_RADIUS = 5
MAGNET_DEPTH = 3
# Includes OOBB print allowances and the overhang bridge envelopes.
NUT_ENVELOPE = {"m3": 3.70, "m6": 5.92}


def axis(span, pitch):
    count = round(span / pitch)
    return [round(-span / 2 + i * pitch, 6) for i in range(count + 1)]


def fastening_axis(span, pitch):
    """Symmetric, near-equal grid intervals, never more than 75 mm apart."""
    if span == 0:
        return [0]
    steps = round(span / pitch)
    divisions = ceil(span / 75)
    if steps % 2 and divisions % 2 == 0:
        divisions += 1
    # Round symmetric halves together; do not drift off the nut/hole grid.
    indices = [round(i * steps / divisions) for i in range(divisions + 1)]
    for i in range((divisions + 1)//2):
        indices[-i-1] = steps-indices[i]
    return [round(-span/2 + i*pitch, 6) for i in indices]


def layout(width=3, height=3, radius_name="m6", variant="basic", joining=True, **_):
    if type(width) is not int or type(height) is not int or (width != 1 and width < 3) or height < 3:
        raise ValueError("Use width 1 or at least 3 and length at least 3 in integer OOBB units")
    if radius_name not in ("m3", "m6") or variant not in ("basic", "magnet_corner", "variety_b"):
        raise ValueError("Expected m3/m6 and basic/magnet_corner/variety_b")
    depth = 12 if radius_name == "m6" else 9
    pitch = 15 if radius_name == "m6" else 7.5
    # Keep the fixed OOBB family contract explicit in definition-backed builds.
    for key, expected in (("pitch_mm",pitch), ("face_depth_mm",FACE_DEPTH), ("mount_size","m6"),
                          ("magnet_diameter_mm",2*MAGNET_RADIUS), ("magnet_height_mm",MAGNET_DEPTH),
                          ("magnet_floor_mm",MIN_WALL)):
        if _.get(key, expected) != expected:
            raise ValueError(f"{key} must be {expected} for this plate family")
    sx, sy = (width - 1) * 15, (height - 1) * 15
    grid = list(product(axis(sx, pitch), axis(sy, pitch)))
    # M6 fasteners occupy interstitial positions, preserving all M6 nuts.
    fx, fy = (sx - 15, sy - 15) if radius_name == "m6" else (sx, sy)
    # On the smallest M3 magnet plate, reserve the physical corners for
    # magnets and replace the adjacent half-grid nuts with the face screws.
    if radius_name == "m3" and variant == "magnet_corner":
        fx -= 15 if width == 3 else 0
        fy -= 15 if height == 3 else 0
    mounts = []
    if variant == "variety_b":
        # Plain through mounts on the four outer OOBB grid intersections.
        mounts = list(product((-sx/2, sx/2), (-sy/2, sy/2)))
        if radius_name == "m3":
            fx, fy = sx-15, sy-15
    magnets = []
    if width == 1:
        # A single row has two ends. Keep the M6 nuts by fastening between
        # them. On the M3 grid these same positions replace working nuts.
        if mounts:
            mounts = [(0, -sy/2), (0, sy/2)]
        fy = sy if radius_name == "m3" and variant == "basic" else sy-15
        fasteners = [(0, y) for y in fastening_axis(fy, pitch)]
        if variant == "magnet_corner":
            # Stagger the terminal screws away from the 10 mm pockets.
            # The disc still has 1 mm of material at the side and end.
            for sign, index in ((-1, 0), (1, -1)):
                magnets.append((-sign, sign*(sy/2+1)))
                fasteners[index] = (sign*2.5, sign*fy/2)
    else:
        fasteners = list(product(fastening_axis(fx, pitch), fastening_axis(fy, pitch)))
    if variant == "magnet_corner" and width != 1:
        # 22 mm corner zones. Maximal symmetric subset of a two-row packing.
        # Clamp the inner row to keep 1 mm webs across the centre of a 3x3.
        ex, ey = (width * 15 - 1) / 2, (height * 15 - 1) / 2
        xs, ys = (ex - 6, max(5.5, ex - 17)), (ey - 6, max(5.5, ey - 17))
        orbits = [[(a*x, b*y) for a, b in product((-1, 1), repeat=2)]
                  for x, y in product(xs, ys)]
        candidates = []
        for count in range(len(orbits) + 1):
            for selected in combinations(orbits, count):
                points = sorted(p for orbit in selected for p in orbit)
                if all(dist(a, b) >= 11 - 1e-6 for a, b in combinations(points, 2)) and all(
                    dist(p, f) >= MAGNET_RADIUS + NUT_ENVELOPE["m3"] + MIN_WALL
                    for p in points for f in fasteners):
                    candidates.append(points)
        magnets = max(candidates, key=len)
    omitted = [p for p in grid if any(dist(p, m) < MAGNET_RADIUS + NUT_ENVELOPE[radius_name] + MIN_WALL
                                     for m in magnets)]
    # Keep the established magnet packing; pause prints restore working nuts
    # at M3 joining positions and omit all dedicated assembly hardware.
    if not joining:
        fasteners = []
    nuts = [p for p in grid if p not in mounts and p not in omitted and p not in fasteners]
    return dict(width=width, height=height, width_mm=width*15-1, height_mm=height*15-1,
                radius_name=radius_name, variant=variant, assembly_depth=depth,
                base_depth=depth-FACE_DEPTH, face_depth=FACE_DEPTH, pitch=pitch,
                face_offset_y=height*15-1+10, print_gap=10, magnet_floor=1,
                magnet_pocket_depth=depth-FACE_DEPTH-1, face_edge_radius=1.5,
                face_top_radius=_.get("face_top_radius_mm",1.5), face_bottom_radius=0,
                plan_radius=_.get("plan_radius_mm",5),
                grid=grid, holes=nuts, nuts=nuts, fasteners=fasteners,
                mounts=mounts, magnets=magnets, omitted=omitted)


def describe_part(part):
    data = layout(**part["oobb_details"])
    return json.loads(json.dumps({key: data[key] for key in ("width_mm", "height_mm", "assembly_depth", "base_depth",
            "face_depth", "pitch", "holes", "nuts", "fasteners", "magnets", "mounts", "omitted",
            "face_offset_y", "print_gap", "magnet_floor", "magnet_pocket_depth", "face_edge_radius",
            "face_top_radius", "face_bottom_radius")}))
