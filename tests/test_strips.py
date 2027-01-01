"""One-wide catalogue, P1S orientation and stack recipe regression tests."""
import math
from types import SimpleNamespace
import unittest

import trimesh

from plate_layout import layout
from working_3mf import orient, print_angle, printer_limits
from working_oomp_populate import catalogue,plate
from working_layered import bridge_source
from working_scad import draw_plate
from project_summary import production_layout


class StripTests(unittest.TestCase):
    def test_stack_face_bridges_only_retaining_countersinks(self):
        dims = {"hole_radius_m3":1.8, "screw_countersunk_radius_m3":3.6,
                "screw_countersunk_height_m3":1.9}
        api = SimpleNamespace(append_full=lambda items, **kw: items["cuts"].append(kw),
                              gv=lambda name, mode: dims[name])
        for nut in ("m3", "m6"):
            for variant in ("basic", "magnet_corner", "variety_b"):
                options = dict(width=1, height=9, radius_name=nut, variant=variant, piece="face")
                regular = draw_plate({"cuts":[]}, api, **options)["cuts"]
                stacked = draw_plate({"cuts":[]}, api, stack_face=True, **options)["cuts"]
                self.assertEqual(regular[0]["shape"], "oobb_rounded_rectangle_rounded")
                self.assertEqual(regular[0]["radius_top"], 1.5)
                self.assertEqual(stacked[0]["shape"], "oobb_plate")
                self.assertEqual(stacked[0]["r"], regular[0]["radius"])
                self.assertEqual(stacked[0]["depth"], 3)
                self.assertEqual(stacked[1:len(regular)], regular[1:])
                bridges = stacked[len(regular):]
                screws = layout(**options)["fasteners"]
                self.assertEqual(len(bridges), 2*len(screws))
                for (x,y), slot, square in zip(screws, bridges[::2], bridges[1::2], strict=True):
                    for step,width,depth in ((slot,7.2,.2), (square,3.6,.4)):
                        self.assertEqual(step["shape"], "oobb_cube_center")
                        self.assertEqual(step["type"], "negative")
                        self.assertEqual(step["mode"], "3dpr")
                        self.assertEqual(step["pos"], [x,y,-.01])
                        self.assertEqual(step["size"][:2], [width,3.6])
                        self.assertAlmostEqual(step["size"][2]-.01, depth)
                with self.assertRaisesRegex(ValueError,"below the countersink"):
                    draw_plate({"cuts":[]}, api, stack_face=True, bridge_layer_mm=.6, **options)

    def test_optional_stacks_can_be_enabled_by_definition(self):
        self.assertNotIn("stack_copies",plate(3,3,"m6"))
        self.assertEqual(plate(3,3,"m6",stack_copies=5)["stack_slots"],[2,4])
        self.assertNotIn("stack_copies",plate(1,3,"m6",stack_copies=0))

    def test_full_matrix(self):
        options = catalogue()
        strips = [p for p in options if p["width"]==1]
        expected = {(n,v,h) for n in ("m3","m6") for v in ("basic","variety_b","magnet_corner") for h in range(3,24)}
        self.assertEqual({(p["radius_name"],p["variant"],p["height"]) for p in strips},expected)
        self.assertEqual(len(strips),len(expected))
        for p in options:
            self.assertEqual("stack_copies" in p,p["width"]==1)
        for p in strips:
            d=layout(**p)
            self.assertEqual(p["stack_copies"],5)
            self.assertEqual(p["stack_slots"],[2,4])
            self.assertEqual(p["bridge_layer_mm"],.2)
            self.assertEqual(d["width_mm"],14)
            self.assertEqual(len(d["magnets"]),2 if p["variant"]=="magnet_corner" else 0)
            self.assertEqual(len(d["mounts"]),2 if p["variant"]=="variety_b" else 0)
            self.assertEqual(len(set(d["fasteners"])), len(d["fasteners"]))
            self.assertEqual(d["mounts"],layout(**p,joining=False)["mounts"])
            self.assertEqual(d["magnets"],layout(**p,joining=False)["magnets"])
            self.assertEqual(p["printed_pieces"][1]["plate"],2 if p["height"]>=17 else 1)
            self.assertEqual(print_angle(d),45 if p["height"]>=17 else 0)
            self.assertTrue(all(math.dist(x,y)>7 for x in d["mounts"] for y in d["fasteners"]))

    def test_diagonal_fit(self):
        with self.assertRaises(ValueError):
            plate(1,24,"m6")
        with self.assertRaises(ValueError):
            plate(1,2,"m3")
        # Same bounding box, opposite diagonals. Only one misses the cutter.
        block = trimesh.creation.box([14,325,3]).apply_translation([0,0,1.5])
        production_layout([("ok",orient(block.copy(),45))], *printer_limits())
        with self.assertRaisesRegex(ValueError,"exclusion"):
            production_layout([("bad",orient(block.copy(),-45))], *printer_limits())

    def test_bridge_steps_follow_the_nuts(self):
        import json
        for nut in ("m6","m3"):
            d=layout(1,7,nut,"variety_b")
            recipe=bridge_source(d,.2)
            self.assertIn("centres = "+json.dumps(d["nuts"]),recipe)
            self.assertIn("2*layer+0.01",recipe)
            self.assertIn("span,bore,layer+0.01",recipe)
