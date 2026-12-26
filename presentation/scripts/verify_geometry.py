"""Audit combined OpenSCAD pairs, functional geometry and export provenance."""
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
    for path in sorted((ROOT/'parts').glob('*/working.yaml')):
        if part_filter not in path.parent.name:
            continue
        part = yaml.safe_load(path.read_text(encoding='utf-8'))
        d = layout(**part['oobb_details'])
        assert part['piece']=='pair' and not part['oobb_details']['run_solidcraft']
        for mode in ('true','3dpr'):
            mesh_path=path.parent/f'{mode}.stl'
            mesh=trimesh.load_mesh(mesh_path)
            assert mesh.is_watertight and mesh.is_winding_consistent and mesh.volume>0,mesh_path
            pieces=sorted(mesh.split(),key=lambda m:m.centroid[1])
            assert len(pieces)==2,(mesh_path,len(pieces))
            assert abs(pieces[1].bounds[0,1]-pieces[0].bounds[1,1]-10)<0.01
            total_probes=0
            for name,solid in zip(('base','face'),pieces):
                depth=d[f'{name}_depth']
                if name=='face': solid.apply_translation([0,-d['face_offset_y'],0])
                assert np.allclose(solid.bounds,[[-d['width_mm']/2,-d['height_mm']/2,0],
                    [d['width_mm']/2,d['height_mm']/2,depth]],atol=0.002),(mesh_path,name,solid.bounds)
                assert solid.euler_number==2-2*(len(d['holes'])+len(d['fasteners'])+len(d['mounts'])),(mesh_path,name,solid.euler_number)
                points,expected,reasons=[],[],[]
                def probe(xy,z,value,reason):
                    points.append([*xy,z]); expected.append(value); reasons.append(reason)
                for xy in d['holes']+d['fasteners']:
                    for z in (0.8,depth-0.8): probe(xy,z,False,'through hole')
                for x,y in d["mounts"]:
                    for z in (0.25,depth-0.25):
                        probe((x+2.8,y),z,False,"M6 corner clearance")
                        probe((x+3.55,y),z,True,"uncounterbored mounting wall")
                if name=='base':
                    nut_depth=(5.5 if mode=='3dpr' else 5) if part['radius_name']=='m6' else (3 if mode=='3dpr' else 2.5)
                    offset=4 if part['radius_name']=='m6' else 2.35
                    for x,y in d['nuts']:
                        probe((x+offset,y),depth-0.8,False,'working nut pocket')
                        probe((x+offset,y),depth-nut_depth-0.8,True,'nut seat floor')
                    for x,y in d['fasteners']:
                        probe((x+2.35,y),1.5,False,'underside retaining nut')
                        probe((x+2.35,y),depth-0.8,True,'retaining nut roof')
                    for xy in d['magnets']:
                        probe(xy,0.95,True,'1 mm magnet floor')
                        probe(xy,1.05,False,'pocket immediately above floor')
                        probe(xy,depth-0.1,False,'top-loading magnet opening')
                else:
                    for xy in d['omitted']: probe(xy,1.5,True,'covered omitted grid hole')
                    for x,y in d['fasteners']:
                        probe((x+2.1,y),2.9,False,'countersunk head')
                        probe((x+2.1,y),0.5,True,'countersink lower land')
                rim=(d['width_mm']/2-0.2,0)
                probe(rim,0.1,True,'flat bottom rim')
                probe(rim,depth-0.1,name=='base','top rim treatment')
                probe(rim,1.5,True,'outer mid-rim material')
                actual=np.concatenate([solid.contains(np.array(points[i:i+64])) for i in range(0,len(points),64)])
                failed=[(points[i],reasons[i],expected[i]) for i in range(len(points)) if actual[i]!=expected[i]]
                assert not failed,(mesh_path,name,failed[:8])
                total_probes+=len(points)
            manifest=json.loads((path.parent/f'{mode}_scad_stl_manifest.json').read_text())
            for key in ('scad','stl'):
                assert hashlib.sha256((path.parent/manifest[key]).read_bytes()).hexdigest()==manifest[f'{key}_sha256']
            source=(path.parent/f'{mode}.scad').read_text()
            assert 'use <' not in source and 'include <' not in source,'SCAD must be self-contained'
            records.append(dict(id=part['id'],mode=mode,backend='openscad',solid_count=2,
                watertight=True,bounds_mm=mesh.bounds.tolist(),functional_probes=total_probes,published_hashes=2))
            print(f"PASS {part['radius_name']} {part['width']}x{part['height']} {part['variant']} {mode}",flush=True)
    assert records,'No matching parts'
    target=ROOT/'build/presentation/qa'
    target.mkdir(parents=True,exist_ok=True)
    report=dict(meshes=len(records),solids=2*len(records),functional_probes=sum(r['functional_probes'] for r in records),
                published_hashes=sum(r['published_hashes'] for r in records),records=records)
    (target/('geometry-pilot.json' if part_filter else 'geometry-catalogue.json')).write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='records'}))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    main(parser.parse_args().filter)
