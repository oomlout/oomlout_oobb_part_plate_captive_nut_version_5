"""Validate renderer cache invalidation and measured mesh bounds."""
from pathlib import Path
import struct
import tempfile
import unittest
from unittest.mock import patch

from PIL import Image
import render_plates as render


class PresentationTests(unittest.TestCase):
    def test_changed_source_key_or_image_invalidates_published_sheet(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "sheet.png"
            Image.new("RGB", (1600, 1000)).save(path)
            record = {"key": "current", "image": "sheet.png"}
            previous = {**record, "sheet_version": render.SHEET_VERSION, "image_sha256": render.sha(path)}
            self.assertTrue(render.reusable(record, previous, root))
            self.assertFalse(render.reusable({**record, "key": "new-geometry"}, previous, root))
            Image.new("RGB", (1600, 1000), "red").save(path)
            self.assertFalse(render.reusable(record, previous, root))

    def test_bounds_are_measured_and_truncated_stl_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "part.stl"
            path.write_bytes(bytes(80) + struct.pack("<I12fH", 1, 0, 0, 1, -2, 1, 0, 5, 1, 3, -2, 9, 0, 0))
            self.assertEqual(render.dimensions(path), [7.0, 8.0, 3.0])
            path.write_bytes(path.read_bytes()[:-1])
            with self.assertRaises(ValueError):
                render.dimensions(path)

    def test_disabled_native_uses_cached_scad_mesh_and_rebuilds_changed_source(self):
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory)
            (root/'true_solidcraft.stl').write_bytes(b'native')
            source=root/'true.scad'; source.write_text('cube(1);')
            data={'oobb_details':{'run_solidcraft':False}}
            mesh=bytes(80)+struct.pack('<I12fH',1,0,0,1,-2,1,0,5,1,3,-2,9,0,0)
            def export(command,**kwargs):
                Path(command[command.index('-o')+1]).write_bytes(mesh)
            with patch.object(render.shutil,'which',return_value='openscad'), patch.object(render.subprocess,'run',side_effect=export) as run:
                result=render.mesh_source(data,root,'true')
                self.assertEqual(result,root/'true.stl')
                self.assertEqual(run.call_count,1)
                self.assertEqual(render.mesh_source(data,root,'true'),result)
                self.assertEqual(run.call_count,1)
                source.write_text('cube(2);')
                render.mesh_source(data,root,'true')
                self.assertEqual(run.call_count,2)
            self.assertEqual(render.mesh_source({'oobb_details':{'run_solidcraft':True}},root,'true'),root/'true.stl')
