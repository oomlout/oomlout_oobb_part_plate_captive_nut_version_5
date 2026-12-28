"""Mechanical constraints and the complete one-line catalogue."""
import copy
from itertools import combinations
from math import dist
from types import SimpleNamespace
import unittest

from plate_layout import layout, NUT_ENVELOPE
from working_oomp_populate import catalogue, plate

ASSEMBLIES = [{k: spec[k] for k in ("width","height","radius_name","variant")} for spec in catalogue()]
from working_scad import draw_plate


class CaptivePlateTests(unittest.TestCase):
    def test_catalogue_and_matching_pieces(self):
        parts = catalogue()
        self.assertEqual(len(ASSEMBLIES), 192)
        self.assertEqual(len(parts), 192)
        for assembly in ASSEMBLIES:
            d = layout(**assembly)
            self.assertEqual(d['width_mm'], assembly['width']*15-1)
            self.assertEqual(d['assembly_depth'], 12 if assembly['radius_name']=='m6' else 9)
            if assembly['variant']=='basic':
                expected = assembly['width']*assembly['height'] if assembly['radius_name']=='m6' else (2*assembly['width']-1)*(2*assembly['height']-1)-len(d['fasteners'])
                self.assertEqual(len(d['nuts']), expected)
            self.assertGreater(len(d['nuts']), 0)
        self.assertTrue(all(p['piece']=='pair' and not p['oobb_details']['run_solidcraft'] for p in parts))
        for nut in ('m3','m6'):
            d=layout(width=10,height=10,radius_name=nut)
            self.assertIn((0,0),d['fasteners'])
            self.assertEqual(len(d['fasteners']),9)

    def test_intake_matches_each_catalogue_plate_assignment(self):
        for source in catalogue():
            new = plate(source["width"], source["height"],source["radius_name"],source["variant"])
            self.assertEqual(new["printed_pieces"],source["printed_pieces"])

    def test_variety_b_replaces_only_four_corners(self):
        entries = [a for a in ASSEMBLIES if a["variant"]=="variety_b" and a["width"]>1]
        self.assertEqual(len(entries),22)
        for spec in entries:
            sx,sy = (spec["width"]-1)*7.5,(spec["height"]-1)*7.5
            for joining in (True,False):
                d = layout(**spec,joining=joining)
                self.assertEqual(set(d["mounts"]),{(-sx,-sy),(-sx,sy),(sx,-sy),(sx,sy)})
                self.assertFalse(d["magnets"] or d["omitted"])
                remaining = set(d["grid"])-set(d["mounts"])-set(d["fasteners"])
                self.assertEqual(set(d["nuts"]),remaining)
                self.assertTrue(all(dist(m,f)>10 for m in d["mounts"] for f in d["fasteners"]))

    def test_even_fastening_and_no_nut_collisions(self):
        for assembly in ASSEMBLIES:
            d = layout(**assembly)
            positions = d['fasteners']
            self.assertEqual(set(positions), {(-x, -y) for x, y in positions})
            if d["width"] == 1:
                ys = sorted(y for x,y in positions)
                gaps = [b-a for a,b in zip(ys,ys[1:])]
                self.assertGreaterEqual(len(ys),2)
                self.assertLessEqual(max(gaps),75)
                self.assertLessEqual(max(gaps)-min(gaps),d["pitch"])
                # Upper nuts and lower retainers occupy different Z ranges.
                # Check the shank against the flats and the face countersink.
                flat = 5.122 if d["radius_name"]=="m6" else 3.0
                self.assertTrue(all(abs(n[1]-f[1]) >= flat+1.8+0.5 for n in d["nuts"] for f in positions))
                self.assertTrue(all(abs(x)+3.6 < 7 for x,y in positions))
                continue
            for coordinate in (0,1):
                edge = max(p[1-coordinate] for p in positions)
                values = sorted(p[coordinate] for p in positions if p[1-coordinate]==edge)
                gaps = [b-a for a,b in zip(values, values[1:])]
                self.assertLessEqual(max(gaps)-min(gaps),d['pitch'])
                self.assertLessEqual(max(gaps),75)
            # Actual hexagonal nut envelopes (overhang cubes are less than this
            # clearance in the diagonal direction of the interstitial M6 nuts).
            r = 5.92 if d['radius_name']=='m6' else 3.47
            self.assertTrue(all(dist(a,b)>=r+3.47 for a in d['nuts'] for b in positions))
            if d['radius_name']=='m3':
                self.assertTrue(set(positions).issubset(d['grid']))

    def test_magnets_have_walls_and_never_block_fasteners(self):
        for assembly in ASSEMBLIES:
            d = layout(**assembly)
            for m in d['magnets']:
                self.assertGreaterEqual(d['width_mm']/2-abs(m[0])-5,1)
                self.assertGreaterEqual(d['height_mm']/2-abs(m[1])-5,1)
                for p in d['nuts']:
                    self.assertGreaterEqual(dist(m,p),6+NUT_ENVELOPE[d['radius_name']])
                for p in d['fasteners']:
                    if d["width"]==1:
                        self.assertGreaterEqual(dist(m,p),5+3.462+0.7)
                    else:
                        self.assertGreaterEqual(dist(m,p),6+NUT_ENVELOPE['m3'])
                self.assertIn((-m[0],-m[1]),d['magnets'])
            for a,b in combinations(d['magnets'],2):
                self.assertGreaterEqual(dist(a,b),11)
            self.assertEqual(d['base_depth']-d['magnet_pocket_depth'],1)

    def test_nut_seats_overhang_and_mating_holes(self):
        def gv(name,mode):
            return {'nut_depth_m6':5.5 if mode=='3dpr' else 5,
                    'nut_depth_m3':3 if mode=='3dpr' else 2.5}[name]
        api=SimpleNamespace(gv=gv,append_full=lambda thing,**kw:thing['requests'].append(copy.deepcopy(kw)))
        for assembly in ASSEMBLIES:
            d=layout(**assembly)
            base,face={'requests':[]},{'requests':[]}
            draw_plate(base,api,**assembly,piece='base')
            draw_plate(face,api,**assembly,piece='face')
            nuts=[p for p in base['requests'] if p['shape']=='oobb_nut']
            self.assertTrue(nuts)
            self.assertTrue(all(n['overhang'] for n in nuts))
            for n in nuts:
                if n['zz']=='top':
                    self.assertEqual(d['assembly_depth']-n['pos'][2],3)
                    self.assertGreaterEqual(n['pos'][2]-n['depth']-0.6,1)
                else:
                    self.assertEqual(n['pos'][2],0)
            def through(thing):
                return [(p['pos'][:2],p.get('radius_name')) for p in thing['requests']
                        if p['shape']=='oobb_hole' and p.get('radius_name')]
            self.assertEqual(through(base),through(face))
            self.assertFalse(any(p['shape']=='oobb_nut' for p in face['requests']))
            countersinks=[p for p in face['requests'] if p['shape']=='oobb_screw_countersunk']
            self.assertEqual(len(countersinks),2*len(d['fasteners']))
            self.assertEqual({p['mode'] for p in countersinks},{'true','3dpr'})
            self.assertTrue(all(p['pos'][2]==3 and p['zz']=='top' and not p['nut_include'] for p in countersinks))

    def test_combined_pair_rounds_face_and_top_loads_magnets(self):
        api=SimpleNamespace(gv=lambda name,mode: 3 if 'm3' in name else 5.5,
                            append_full=lambda thing,**kw:thing['requests'].append(copy.deepcopy(kw)))
        for assembly in ASSEMBLIES:
            d=layout(**assembly)
            pair={'requests':[]}
            draw_plate(pair,api,**assembly,piece='pair',depth=d['base_depth'])
            bodies=[r for r in pair['requests'] if r['type']=='positive']
            self.assertEqual([r['shape'] for r in bodies],['oobb_plate','oobb_rounded_rectangle_rounded'])
            self.assertEqual(bodies[1]['pos'],[0,d['face_offset_y'],0])
            self.assertEqual((bodies[1]['radius_top'],bodies[1]['radius_bottom']),(1.5,0))
            magnets=[r for r in pair['requests'] if r['shape']=='oobb_hole' and r.get('radius')==5]
            self.assertEqual(len(magnets),len(d['magnets']))
            for m in magnets:
                self.assertEqual(m['pos'][2],1)
                self.assertAlmostEqual(m['depth'],d['base_depth']-1+0.01)

    def test_invalid_dimensions_fail(self):
        for kwargs in ({'width':2},{'height':3.5},{'radius_name':'m4'},{'variant':'typo'}):
            with self.assertRaises(ValueError): layout(**kwargs)
