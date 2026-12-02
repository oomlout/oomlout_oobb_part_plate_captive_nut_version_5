"""Build editable P1S plates for two-piece and pause-print formats."""
import argparse
import json
from pathlib import Path
import sys
from zipfile import ZipFile
import trimesh
import yaml

ROOT = Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'components/print_profiles'))
from project_summary import SummaryPlate,arrange,xy
from print_projects import publish_print_projects,slice_print_projects
from print_project_readmes import update_print_links


def records():
    for path in sorted((ROOT/'parts').glob('*/working.yaml')):
        data=yaml.safe_load(path.read_bytes())
        if (data.get('oobb_details') or {}).get('piece')=='pair':
            yield path.parent,data


def main(**kwargs):
    part_filter=kwargs.get('filter','')
    template=ROOT/'source_file/print_profiles/default.3mf'
    with ZipFile(template) as z: printer=json.loads(z.read('Metadata/project_settings.config'))
    corners=xy(printer['printable_area']); bed=corners.max(axis=0)-corners.min(axis=0)
    excluded=[(p.min(axis=0),p.max(axis=0)) for p in xy(printer.get('bed_exclude_area',[])).reshape(-1,4,2)]
    limits=(bed,excluded,float(printer['printable_height']))
    plates=[]
    for folder,data in records():
        if part_filter not in folder.name:continue
        details=data['oobb_details']; nut=details['radius_name'].upper();size=f"{details['width']} × {details['height']}";variant=details['variant'].replace('_',' ')
        name=f"{nut} {size} · {variant}"
        source=folder/'3dpr.stl';mesh=trimesh.load_mesh(source)
        components=sorted(mesh.split(),key=lambda m:m.extents[2],reverse=True)
        if len(components)!=2 or not all(m.is_volume for m in components):raise ValueError(f'Expected base and face: {source}')
        pieces=[('Base',components[0]),('Face',components[1])]
        rel=source.relative_to(ROOT).as_posix()
        notes='Insert the working nuts; fit the face and secure with M3 hardware.'
        if details['variant']=='magnet_corner':notes+=' Insert magnets with matching polarity before closing.'
        try:arrange(pieces,*limits)
        except ValueError:
            for title,piece in pieces:
                arrange([(title,piece)],*limits)
                plates.append(SummaryPlate(part_id=folder.name,name=f'{name} · {title}',pieces=[(title,piece)],source_stls=[rel],notes=notes))
        else:
            plates.append(SummaryPlate(part_id=folder.name,name=f'{name} · Base and face',pieces=pieces,source_stls=[rel],notes=notes))
        pause=folder/f"3dpr_pause_print_at{details['depth']}mm.stl"
        single=trimesh.load_mesh(pause)
        shells=single.split(only_watertight=False)
        if not single.is_volume or sum(shell.volume>1e-6 for shell in shells)!=1:raise ValueError(f'Invalid pause-print solid: {pause}')
        pause_notes=f"Set a slicer pause after {details['depth']} mm, then insert the nuts"
        if details['variant']=='magnet_corner':pause_notes+=' and magnets'
        pause_notes+=' before resuming. The file does not add the pause automatically.'
        plates.append(SummaryPlate(part_id=folder.name,name=f'{name} · Pause print',pieces=[('Pause-print plate',single)],
            source_stls=[pause.relative_to(ROOT).as_posix()],notes=pause_notes))
    if not plates:raise ValueError('No matching printable parts')
    indexes=publish_print_projects(plates=plates,template=template,repo_root=ROOT,title='OOBB captive-nut plates',full_catalogue=not part_filter)
    if kwargs.get('slice_profiles',False):slice_print_projects(indexes)
    update_print_links(ROOT,indexes)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    parser.add_argument('--slice',action='store_true',dest='slice_profiles')
    main(**vars(parser.parse_args()))
