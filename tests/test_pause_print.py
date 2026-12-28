"""Pause prints restore working grid nuts and omit assembly hardware."""
import copy
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch

import pause_print
from plate_layout import layout
from working_scad import draw_plate
from working_oomp_populate import catalogue


class PausePrintTests(unittest.TestCase):
    def test_assembled_recipe_has_no_joining_features(self):
        api=SimpleNamespace(gv=lambda key,mode:3 if 'm3' in key else 5.5,
                            append_full=lambda thing,**kw:thing['requests'].append(copy.deepcopy(kw)))
        for part in catalogue():
            d=layout(**part['oobb_details'],joining=False)
            height=d['base_depth']
            self.assertEqual(pause_print.filename(part),f'3dpr_pause_print_at{height}mm')
            thing={'requests':[]}
            draw_plate(thing,api,**dict(part['oobb_details'],piece='assembled',mode='3dpr'))
            self.assertFalse(d['fasteners'])
            self.assertFalse(any(r['shape']=='oobb_screw_countersunk' for r in thing['requests']))
            nuts=[r for r in thing['requests'] if r['shape']=='oobb_nut']
            self.assertEqual(len(nuts),len(d['nuts']))
            self.assertTrue(all(r['zz']=='top' and r['overhang'] for r in nuts))
            bodies=[r for r in thing['requests'] if r['type']=='positive']
            self.assertEqual(bodies[1]['pos'],[0,0,height])
            self.assertEqual(bodies[1]['radius_bottom'],0)
            if part['radius_name']=='m3':
                normal=layout(**part['oobb_details'])
                # The two screws beside strip magnets sit off the working grid.
                restored = set(normal["fasteners"]) & set(normal["grid"])
                self.assertEqual(set(d['nuts'])-set(normal['nuts']),restored)
                self.assertEqual(set(d["nuts"]),set(d["grid"])-set(d["omitted"])-set(d["mounts"]))

    def test_existing_files_untouched_and_unchanged_source_reused(self):
        with tempfile.TemporaryDirectory() as directory:
            folder=Path(directory)
            originals={'3dpr.scad':b'existing source','3dpr.stl':b'existing mesh','working.yaml':b'existing metadata'}
            for name,data in originals.items(): (folder/name).write_bytes(data)
            part=catalogue()[0]
            with patch('pause_print.assembled_source',return_value='cube(1);'), patch('render_plates.mesh_source') as mesh:
                pause_print.export(part,folder)
                target=folder/'3dpr_pause.scad'
                before=target.stat().st_mtime_ns
                pause_print.export(part,folder)
                self.assertEqual(target.stat().st_mtime_ns,before)
                self.assertEqual(mesh.call_args.args[2],'3dpr_pause')
            for name,data in originals.items(): self.assertEqual((folder/name).read_bytes(),data)

    def test_invalid_piece_is_rejected(self):
        with self.assertRaises(ValueError):
            pause_print.assembled_source(dict(catalogue()[0],piece='face'))
