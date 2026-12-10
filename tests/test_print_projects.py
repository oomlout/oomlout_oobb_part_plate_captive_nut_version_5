"""Check that an enclosed-magnet pause print remains one physical solid."""
from pathlib import Path
from zipfile import ZipFile
import unittest
from xml.etree import ElementTree as ET
import numpy as np
import trimesh
import yaml

ROOT=Path(__file__).resolve().parents[1]
NS='{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}'

class PrintProjectTests(unittest.TestCase):
    def test_pause_plate_retains_internal_magnet_cavities(self):
        folder=next((ROOT/'parts').glob('*m3_magnet_corner_3_width*'))
        index=yaml.safe_load((folder/'plates.yaml').read_bytes())
        volume=index['files'][0]
        pause_index=next(i for i,row in enumerate(volume['plates']) if 'Pause print' in row['name'])
        with ZipFile(folder/volume['file']) as z:
            model=ET.fromstring(z.read('3D/3dmodel.model'))
            config=ET.fromstring(z.read('Metadata/model_settings.config'))
            pauses=ET.fromstring(z.read('Metadata/custom_gcode_per_layer.xml'))
        pause_plate=pauses.find('plate')
        self.assertEqual(pause_plate.find('plate_info').get('id'),str(pause_index+1))
        self.assertEqual(pause_plate.find('layer').get('top_z'),'6')
        self.assertEqual(pause_plate.find('layer').get('gcode'),'M400 U1')
        instance=config.findall('plate')[pause_index].find("model_instance/metadata[@key='object_id']")
        profile = config.find(f"object[@id='{instance.get('value')}']/metadata[@key='enable_support']")
        self.assertEqual(profile.get('value'),'0')
        obj=model.find(f"{NS}resources/{NS}object[@id='{instance.get('value')}']")
        volume_id=obj.find(f'{NS}components/{NS}component').get('objectid')
        mesh=model.find(f"{NS}resources/{NS}object[@id='{volume_id}']/{NS}mesh")
        vertices=np.array([[float(v.get(a)) for a in 'xyz'] for v in mesh.find(NS+'vertices')])
        faces=np.array([[int(f.get(k)) for k in ('v1','v2','v3')] for f in mesh.find(NS+'triangles')])
        actual=trimesh.Trimesh(vertices=vertices,faces=faces,process=True)
        source=trimesh.load_mesh(folder/'3dpr_pause.stl')
        self.assertTrue(actual.is_volume)
        self.assertEqual(actual.body_count,source.body_count)
        self.assertGreater(actual.body_count,1)
        self.assertAlmostEqual(actual.volume,source.volume,places=3)
