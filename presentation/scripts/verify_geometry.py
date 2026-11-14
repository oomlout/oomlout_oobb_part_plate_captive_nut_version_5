"""Audit finished CAD meshes, functional openings, blind pockets and provenance."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import trimesh
import yaml

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from plate_layout import layout


def main(part_filter=''):
    records = []
    metadata = sorted((ROOT/'parts').glob('*/working.yaml'))
    for path in metadata:
        if part_filter not in path.parent.name:
            continue
        part = yaml.safe_load(path.read_text(encoding='utf-8'))
        d = layout(**part['oobb_details'])
        depth = part['depth']
        for mode in ('true','3dpr'):
            mesh_path = path.parent/f'{mode}_solidcraft.stl'
            mesh = trimesh.load_mesh(mesh_path)
            assert mesh.is_watertight and mesh.is_winding_consistent and mesh.volume > 0, mesh_path
            assert len(mesh.split()) == 1, mesh_path
            assert np.allclose(mesh.bounds, [[-d['width_mm']/2,-d['height_mm']/2,0],
                                            [d['width_mm']/2,d['height_mm']/2,depth]], atol=0.002), mesh_path
            assert mesh.euler_number == 2-2*(len(d['holes'])+len(d['fasteners'])), (mesh_path, mesh.euler_number)
            points, expected, reasons = [], [], []
            def probe(xy,z,solid,reason):
                points.append([xy[0],xy[1],z]); expected.append(solid); reasons.append(reason)
            for xy in d['holes'] + d['fasteners']:
                for z in (0.8,depth-0.8): probe(xy,z,False,'through hole')
            if part['piece']=='base':
                nut_depth = (5.5 if mode=='3dpr' else 5) if part['radius_name']=='m6' else (3 if mode=='3dpr' else 2.5)
                offset = 4.0 if part['radius_name']=='m6' else 2.35
                for x,y in d['nuts']:
                    probe((x+offset,y),depth-0.8,False,'working hex pocket')
                    probe((x+offset,y),depth-nut_depth-0.8,True,'material below nut seat')
                for x,y in d['fasteners']:
                    probe((x+2.35,y),1.5,False,'underside M3 nut')
                    probe((x+2.35,y),depth-0.8,True,'retaining nut roof')
                for xy in d['magnets']:
                    probe(xy,1.5,False,'magnet pocket')
                    probe(xy,3.5,True,'magnet pocket roof')
            else:
                for xy in d['omitted']: probe(xy,1.5,True,'omitted corner hole covered')
                for x,y in d['fasteners']:
                    probe((x+2.1,y),2.9,False,'countersunk head recess')
                    probe((x+2.1,y),0.5,True,'material below countersink')
            # Bound ray-casting memory for the dense 19x19 M3 hole grid.
            actual = np.concatenate([mesh.contains(np.array(points[i:i+64])) for i in range(0,len(points),64)])
            failures = [(points[i],reasons[i],expected[i]) for i in range(len(points)) if actual[i]!=expected[i]]
            assert not failures, (mesh_path, failures[:8])
            manifest = json.loads((path.parent/f'{mode}_solidcraft_manifest.json').read_text())
            for item in manifest['published_files']:
                assert hashlib.sha256((path.parent/item['file']).read_bytes()).hexdigest()==item['sha256']
            records.append(dict(id=part['id'],mode=mode,bounds_mm=mesh.bounds.tolist(),
                watertight=True,solid_count=1,euler_number=mesh.euler_number,
                volume_mm3=float(mesh.volume),functional_probes=len(points),
                published_hashes=len(manifest['published_files'])))
            print(f'PASS {part["radius_name"]} {part["width"]} {part["variant"]} {part["piece"]} {mode}', flush=True)
    assert records, 'No matching parts'
    target=ROOT/'build/presentation/qa'
    target.mkdir(parents=True,exist_ok=True)
    report=dict(meshes=len(records),functional_probes=sum(r['functional_probes'] for r in records),
                published_hashes=sum(r['published_hashes'] for r in records),records=records)
    (target/('geometry-pilot.json' if part_filter else 'geometry.json')).write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='records'}))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    main(parser.parse_args().filter)
