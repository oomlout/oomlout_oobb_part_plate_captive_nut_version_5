"""Backend-independent dimensions and symmetric captive-nut plate layouts."""
import json
from itertools import combinations, product
from math import dist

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
    """Equal intervals on the selected grid, never more than 75 mm apart."""
    steps = round(span / pitch)
    divisions = next(n for n in range(1, steps + 1)
                     if steps % n == 0 and steps / n * pitch <= 75)
    return axis(span, span / divisions)


def layout(width=3, height=3, radius_name="m6", variant="basic", **_):
    if any(type(n) is not int or n < 3 for n in (width, height)):
        raise ValueError("Plate width and height must be integer OOBB sizes of at least 3")
    if radius_name not in ("m3", "m6") or variant not in ("basic", "magnet_corner"):
        raise ValueError("Expected m3/m6 and basic/magnet_corner")
    depth = 12 if radius_name == "m6" else 9
    pitch = 15 if radius_name == "m6" else 7.5
    sx, sy = (width - 1) * 15, (height - 1) * 15
    grid = list(product(axis(sx, pitch), axis(sy, pitch)))
    # M6 fasteners occupy interstitial positions, preserving all M6 nuts.
    fx, fy = (sx - 15, sy - 15) if radius_name == "m6" else (sx, sy)
    # On the smallest M3 magnet plate, reserve the physical corners for
    # magnets and replace the adjacent half-grid nuts with the face screws.
    if radius_name == "m3" and variant == "magnet_corner":
        fx -= 15 if width == 3 else 0
        fy -= 15 if height == 3 else 0
    fasteners = sorted(set(
        [(x, y) for x in fastening_axis(fx, pitch) for y in (-fy / 2, fy / 2)] +
        [(x, y) for y in fastening_axis(fy, pitch) for x in (-fx / 2, fx / 2)]))
    magnets = []
    if variant == "magnet_corner":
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
    nuts = [p for p in grid if p not in omitted and p not in fasteners]
    return dict(width=width, height=height, width_mm=width*15-1, height_mm=height*15-1,
                radius_name=radius_name, variant=variant, assembly_depth=depth,
                base_depth=depth-FACE_DEPTH, face_depth=FACE_DEPTH, pitch=pitch,
                grid=grid, holes=nuts, nuts=nuts, fasteners=fasteners,
                magnets=magnets, omitted=omitted)


def describe_part(part):
    data = layout(**part["oobb_details"])
    return json.loads(json.dumps({key: data[key] for key in ("width_mm", "height_mm", "assembly_depth", "base_depth",
            "face_depth", "pitch", "holes", "nuts", "fasteners", "magnets", "omitted")}))
