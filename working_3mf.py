"""Build editable P1S plates for two-piece and pause-print formats."""
import argparse
import math
import json
from pathlib import Path
import sys
from zipfile import ZipFile
from types import SimpleNamespace
from functools import lru_cache
import trimesh
import yaml

ROOT = Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'components/print_profiles'))
from project_summary import SummaryPlate,arrange,xy,production_layout
from print_projects import publish_print_projects,slice_print_projects
from print_project_readmes import update_print_links


def records(part_filter=""):
    from working_oomp_populate import build_oomp_id, catalogue
    for definition in catalogue():
        identity = build_oomp_id(definition)
        if part_filter not in identity:
            continue
        folder = ROOT / "parts" / identity
        yield folder, yaml.safe_load((folder / "working.yaml").read_bytes())


TEMPLATE = ROOT / "source_file/print_profiles/default.3mf"


@lru_cache(maxsize=1)
def printer_limits(template=TEMPLATE):
    with ZipFile(template) as z: printer=json.loads(z.read('Metadata/project_settings.config'))
    corners=xy(printer['printable_area']); bed=corners.max(axis=0)-corners.min(axis=0)
    excluded=[(p.min(axis=0),p.max(axis=0)) for p in xy(printer.get('bed_exclude_area',[])).reshape(-1,4,2)]
    return bed,excluded,float(printer['printable_height'])


def print_angle(geometry):
    """Use the back-left to front-right diagonal to miss the P1S cutter."""
    bed, excluded, height = printer_limits()
    width, length = geometry["width_mm"], geometry["height_mm"]
    if length <= bed[1]-6:
        return 0
    radius = geometry["plan_radius"]
    extent = (width+length-4*radius)/math.sqrt(2)+2*radius
    if extent > min(bed)-6:
        raise ValueError("Rounded plate exceeds the P1S diagonal with 3 mm margins")
    return 45


def orient(mesh, angle):
    if angle:
        mesh.apply_transform(trimesh.transformations.rotation_matrix(math.radians(angle), [0,0,1]))
    return mesh


def face_plate_number(geometry):
    """Check both the bed perimeter and the profile's excluded area at intake."""
    if print_angle(geometry):
        return 2
    pieces = []
    for role in ("base","face"):
        size = [geometry["width_mm"],geometry["height_mm"],geometry[f"{role}_depth"]]
        pieces.append((role,SimpleNamespace(extents=size)))
    limits = printer_limits()
    try:
        arrange(pieces,*limits)
    except ValueError:
        for piece in pieces:
            arrange([piece],*limits)
        return 2
    return 1


def main(**kwargs):
    part_filter=kwargs.get('filter','')
    template=TEMPLATE
    limits=printer_limits(template)
    plates=[]
    for folder, data in records(part_filter):
        details=data['oobb_details']; nut=details['radius_name'].upper();size=f"{details['width']} × {details['height']}";variant=details['variant'].replace('_',' ')
        name=f"{nut} {size} · {variant}"
        source=folder/'3dpr.stl';mesh=trimesh.load_mesh(source)
        components=sorted(mesh.split(),key=lambda m:m.extents[2],reverse=True)
        if len(components) != 2:
            raise ValueError(f'Expected base and face: {source}')
        from plate_layout import layout
        angle = print_angle(layout(**details))
        pieces = [('Base', orient(components[0].copy(),angle)), ('Face', orient(components[1].copy(),angle))]
        rel=source.relative_to(ROOT).as_posix()
        notes='Insert the working nuts; fit the face and secure with M3 hardware.'
        if details['variant']=='magnet_corner':notes+=' Insert magnets with matching polarity before closing.'
        if details['variant']=='variety_b':
            notes+=' Keep both M6 end holes clear.' if details['width']==1 else ' Keep the four M6 corner holes clear.'
        try:arrange(pieces,*limits)
        except ValueError:
            for title,piece in pieces:
                (production_layout if angle else arrange)([(title,piece)],*limits)
                plates.append(SummaryPlate(part_id=folder.name,name=f'{name} · {title}',pieces=[(title,piece)],source_stls=[rel],notes=notes,keep_layout=bool(angle)))
        else:
            plates.append(SummaryPlate(part_id=folder.name,name=f'{name} · Base and face',pieces=pieces,source_stls=[rel],notes=notes))
        if [p["plate"] for p in details["printed_pieces"]] != ([1,1] if len(plates[-1].pieces)==2 else [1,2]):
            raise ValueError(f"Indexed plate numbers disagree with P1S layout for {folder.name}")
        pause=folder/"3dpr_pause.stl"
        single=orient(trimesh.load_mesh(pause),angle)
        pause_notes=f"Bambu Studio pauses after {details['depth']} mm. Insert the nuts"
        if details['variant']=='magnet_corner':pause_notes+=' and magnets'
        pause_notes+=' before resuming.'
        plates.append(SummaryPlate(part_id=folder.name,name=f'{name} · Pause print',pieces=[('Pause-print plate',single)],
            source_stls=[pause.relative_to(ROOT).as_posix()],notes=pause_notes, pause_after_mm=details["depth"],keep_layout=bool(angle)))
    if not plates:raise ValueError('No matching printable parts')
    indexes=publish_print_projects(plates=plates,template=template,repo_root=ROOT,title='OOBB captive-nut plates',full_catalogue=not part_filter)
    if kwargs.get('slice_profiles',False):slice_print_projects(indexes)
    update_print_links(ROOT,indexes)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    parser.add_argument('--slice',action='store_true',dest='slice_profiles')
    main(**vars(parser.parse_args()))
