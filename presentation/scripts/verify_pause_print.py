"""Verify only the additional assembled pause-print format."""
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


def main(part_filter=""):
    records = []
    for metadata in sorted((ROOT / 'parts').glob('*/working.yaml')):
        if part_filter not in metadata.parent.name:
            continue
        part = yaml.safe_load(metadata.read_text(encoding='utf-8'))
        d = layout(**part['oobb_details'], joining=False)
        original = layout(**part['oobb_details'])
        stem = "3dpr_pause"
        mesh = trimesh.load_mesh(metadata.parent / f'{stem}.stl')
        assert mesh.is_watertight and mesh.is_winding_consistent
        # Closed internal voids can have their own inward-facing mesh shells.
        # There must be only one physical positive-volume body.
        assert sum(shell.volume > 0 for shell in mesh.split()) == 1
        assert np.allclose(mesh.bounds, [[-d['width_mm']/2, -d['height_mm']/2, 0],
                                        [d['width_mm']/2, d['height_mm']/2, d['assembly_depth']]], atol=0.002)
        points, expected, reasons = [], [], []

        def probe(xy, z, solid, reason):
            points.append([*xy, z]); expected.append(solid); reasons.append(reason)

        pause = d['base_depth']
        for xy in d['holes'] + d['fasteners']:
            for z in (0.8, pause-0.2, pause+0.2, d['assembly_depth']-0.2):
                probe(xy, z, False, 'aligned through hole')
        for x,y in d["mounts"]:
            for z in (0.25,pause-0.25,pause+0.25,d["assembly_depth"]-0.25):
                probe((x+2.8,y),z,False,"M6 corner clearance")
                probe((x+3.55,y),z,True,"no mounting nut trap")
        nut_offset = 4 if part['radius_name'] == 'm6' else 2.35
        nut_depth = 5.5 if part['radius_name'] == 'm6' else 3
        for x, y in d['nuts']:
            probe((x+nut_offset, y), pause-0.1, False, 'nut pocket open at pause')
            probe((x+nut_offset, y), pause+0.1, True, 'nut retained by resumed face')
            probe((x+nut_offset, y), pause-nut_depth-0.8, True, 'nut seat floor')
        for x, y in original['fasteners']:
            probe((x+2.35, y), 1.5, True, 'no underside joining-nut pocket')
            probe((x+2.1, y), d['assembly_depth']-0.1, True, 'no countersink')
            if part['radius_name']=='m6':
                for z in (1.5,pause-0.1,pause+0.1,d['assembly_depth']-0.1):
                    probe((x,y),z,True,'no interstitial joining bore')
        rim=(d['width_mm']/2-0.2,0)
        probe(rim,0.1,True,'flat base underside')
        probe(rim,pause+0.1,True,'flat face underside at joint')
        probe(rim,d['assembly_depth']-0.1,False,'rounded face top')
        for xy in d['magnets']:
            probe(xy, 0.95, True, '1 mm magnet floor')
            probe(xy, 1.05, False, 'magnet recess')
            probe(xy, pause-0.1, False, 'magnet insertion at pause')
            probe(xy, pause+0.1, True, 'magnet covered by resumed face')
        actual = np.concatenate([mesh.contains(np.array(points[i:i+64])) for i in range(0, len(points), 64)])
        failures = [(points[i], reasons[i]) for i in range(len(points)) if actual[i] != expected[i]]
        assert not failures, (metadata, failures[:8])
        manifest = json.loads((metadata.parent / f'{stem}_scad_stl_manifest.json').read_text())
        for key in ('scad', 'stl'):
            assert hashlib.sha256((metadata.parent / manifest[key]).read_bytes()).hexdigest() == manifest[f'{key}_sha256']
        records.append(dict(id=part['id'], pause_mm=pause, solid_count=1, watertight=True,
                            functional_probes=len(points), hashes=2))
        print(f"PASS {part['radius_name']} {part['width']}x{part['height']} {part['variant']}", flush=True)
    assert records
    result = dict(meshes=len(records), functional_probes=sum(r['functional_probes'] for r in records),
                  hashes=sum(r['hashes'] for r in records), records=records)
    target = ROOT / ('build/presentation/qa/pause-print-pilot.json' if part_filter else 'build/presentation/qa/pause-print.json')
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(result, indent=2)+'\n', encoding='utf-8')
    print(json.dumps({k: v for k, v in result.items() if k != 'records'}))


if __name__ == '__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    main(parser.parse_args().filter)
