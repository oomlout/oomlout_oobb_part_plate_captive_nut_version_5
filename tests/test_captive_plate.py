"""Mechanical constraints and the complete one-line catalogue."""
import copy
from itertools import combinations
from math import dist
from types import SimpleNamespace
import unittest

from plate_layout import layout, NUT_ENVELOPE
from working_oomp_populate import ASSEMBLIES, catalogue
from working_scad import draw_plate


class CaptivePlateTests(unittest.TestCase):
    def test_catalogue_and_matching_pieces(self):
        parts = catalogue()
        self.assertEqual(len(ASSEMBLIES), 8)
        self.assertEqual(len(parts), 16)
        for assembly in ASSEMBLIES:
            d = layout(**assembly)
            self.assertEqual(d['width_mm'], {3:44, 10:149}[assembly['width']])
            self.assertEqual(d['assembly_depth'], 12 if assembly['radius_name']=='m6' else 9)
            if assembly['variant']=='basic':
                expected = assembly['width']**2 if assembly['radius_name']=='m6' else (2*assembly['width']-1)**2-len(d['fasteners'])
                self.assertEqual(len(d['nuts']), expected)
            self.assertGreater(len(d['nuts']), 0)
        from oomp_populate_helper import build_oomp_id
        by_id = {build_oomp_id(p):p for p in parts}
        for identifier,p in by_id.items():
            other = by_id[p['matching_part']]
            self.assertEqual(other['matching_part'], identifier)
            self.assertNotEqual(p['piece'], other['piece'])

    def test_even_fastening_and_no_nut_collisions(self):
        for assembly in ASSEMBLIES:
            d = layout(**assembly)
            positions = d['fasteners']
            for coordinate in (0,1):
                edge = max(p[1-coordinate] for p in positions)
                values = sorted(p[coordinate] for p in positions if p[1-coordinate]==edge)
                gaps = [b-a for a,b in zip(values, values[1:])]
                self.assertEqual(len(set(gaps)),1)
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
                    self.assertGreaterEqual(dist(m,p),6+NUT_ENVELOPE['m3'])
                self.assertIn((-m[0],-m[1]),d['magnets'])
            for a,b in combinations(d['magnets'],2):
                self.assertGreaterEqual(dist(a,b),11)
            self.assertGreaterEqual(d['base_depth']-3,1)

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

    def test_invalid_dimensions_fail(self):
        for kwargs in ({'width':2},{'height':3.5},{'radius_name':'m4'},{'variant':'typo'}):
            with self.assertRaises(ValueError): layout(**kwargs)
