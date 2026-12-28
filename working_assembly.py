"""Build illustrated, signature-padded books for the captive-nut assemblies."""
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
import csv
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys

import numpy as np
import trimesh
import yaml
from PIL import Image
from plate_layout import layout
from working_printed_pieces import book_part, describe
from oomp_labels import printed_codes
sys.path.insert(0,str(Path(__file__).resolve().parent / "components"))
from plate_assembly import assembly_booklet, assembly_viewer

ROOT=Path(__file__).resolve().parent
TOOLS=ROOT/'components/plate_assembly'
CACHE=ROOT/'build/plate_assembly'
URL='https://github.com/oomlout/oomlout_oobb_part_plate_captive_nut_version_5'
NOTICE='AI-generated CAD images and instructions. Errors possible.'


def records():
    for path in sorted((ROOT/'parts').glob('*/working.yaml')):
        data=yaml.safe_load(path.read_bytes())
        if (data.get('oobb_details') or {}).get('piece')=='pair':yield path.parent,data


def hardware_code(identity):
    return printed_codes({"id":identity})[0]


def annulus(outer, inner, height, sections=6):
    mesh=trimesh.creation.annulus(r_min=inner,r_max=outer,height=height,sections=sections)
    mesh.apply_translation([0,0,height/2]);return mesh


def screw(length):
    # Countersunk M3: 3 mm shank and a nominal 6 mm head, overall length.
    profile=np.array([[0,0],[1.5,0],[1.5,length-1.6],[3,length],[0,length]])
    return trimesh.creation.revolve(profile,sections=32)


def combined(mesh,points,z):
    copies=[]
    for x,y in points:
        part=mesh.copy();part.apply_translation([x,y,z]);copies.append(part)
    return trimesh.util.concatenate(copies)


def prepare(part_filter="", views_only=False):
    CACHE.mkdir(parents=True,exist_ok=True)
    jobs=[]; books=[]
    def job(target,objects):
        target.parent.mkdir(parents=True,exist_ok=True)
        jobs.append(dict(target=str(target.resolve()),objects=objects,eye=[1.15,-1.55,1.35],size=820))
    def inst(path,role):return [str(path.resolve()),role,[0,0,0],[0,0,0]]
    for folder,part in records():
        if part_filter not in folder.name:continue
        d=layout(**part['oobb_details']);name=folder.name;stage=CACHE/name;stage.mkdir(parents=True,exist_ok=True)
        output=folder/'assembly';raw=output/'render/raw';raw.mkdir(parents=True,exist_ok=True)
        pair=trimesh.load_mesh(folder/'3dpr.stl');base,face=sorted(pair.split(),key=lambda mesh:mesh.extents[2],reverse=True)
        face.apply_translation([0,-(face.bounds[0,1]+face.bounds[1,1])/2,d['base_depth']])
        sources={}
        for key,mesh in [('base',base),('face',face)]:
            path=stage/(key+'.stl');mesh.export(path);sources[key]=path
        nutheight=5 if d['radius_name']=='m6' else 2.4
        worknut=annulus((10 if d['radius_name']=='m6' else 5.5)/np.sqrt(3),3.2 if d['radius_name']=='m6' else 1.6,nutheight)
        joinnut=annulus(5.5/np.sqrt(3),1.6,2.4);length=12 if d['radius_name']=='m6' else 10
        if d["width"] == 1 and d["radius_name"] == "m6":
            joinnut.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2,[0,0,1]))
        fastener=screw(length);magnet=trimesh.creation.cylinder(radius=5,height=3,sections=32);magnet.apply_translation([0,0,1.5])
        hardware={'working_nut':worknut,'joining_nut':joinnut,'screw':fastener,'magnet':magnet}
        for key,mesh in hardware.items():
            path=stage/(key+'.stl');mesh.export(path);sources[key]=path
        for key,mesh,points,z in [('working_group',worknut,d['nuts'],d['base_depth']-nutheight),
                                  ('joining_group',joinnut,d['fasteners'],0),
                                  ('screw_group',fastener,d['fasteners'],d['assembly_depth']-length),
                                  ('magnet_group',magnet,d['magnets'],d['magnet_floor'])]:
            if points:
                path=stage/(key+'.stl');combined(mesh,points,z).export(path);sources[key]=path
        rows = describe(folder,part["oobb_details"]["printed_pieces"]) if views_only else json.loads((folder/"pieces.json").read_bytes())
        parts = {row["role"]: book_part(row, URL) for row in rows}
        entries=[('working_nut',f"{d['radius_name'].upper()} working nut",'hardware_nut_'+d['radius_name'],len(d['nuts'])),
                 ('joining_nut','M3 joining nut','hardware_nut_m3',len(d['fasteners'])),
                 ('screw',f'M3 × {length} countersunk',f'hardware_screw_countersunk_hex_head_black_m3_diameter_{length}_mm_length',len(d['fasteners']))]
        for key,label,identity,quantity in entries:
            code=hardware_code(identity)
            parts[key]=dict(key=key,id=identity,name=label,quantity=quantity,md5_6_alpha=code,
                            short_url='https://oom.lt/a/'+code,short_label='oom.lt/a/'+code)
        if d['magnets']:
            parts['magnet']=dict(key='magnet',id='unregistered magnet, 10 × 3 mm',name='Magnet 10 × 3 mm',quantity=len(d['magnets']))
        groups=[{'base':1},{'working_nut':len(d['nuts']),'joining_nut':len(d['fasteners'])}, {'face':1},{'screw':len(d['fasteners'])}]
        if d['magnets']:groups[1]['magnet']=len(d['magnets'])
        actions=['Place the printed base with its nut pockets facing up.',
                 'Seat the working nuts in the top pockets and fit the M3 joining nuts from underneath.'+(' Insert the magnets and check polarity.' if d['magnets'] else ''),
                 'Align and place the printed face on the base.',
                 f"Fit {len(d['fasteners'])} M3 × {length} mm countersunk screws and check engagement."+(' The nominal 10 mm screws protrude about 1 mm below the M3 base.' if length==10 else '')]
        steps=[dict(key=f'step_{i:02d}',title=action,action=action,loose_parts=group) for i,(action,group) in enumerate(zip(actions,groups),1)]
        state1=[inst(sources['base'],'teal')]
        state2=state1+[inst(sources[k],'steel') for k in ('working_group','joining_group','magnet_group') if k in sources]
        state3=state2+[inst(sources['face'],'teal')]
        state4=state3+[inst(sources['screw_group'],'steel')]
        for i,state in enumerate((state1,state2,state3,state4),1):job(raw/f'step_{i:02d}.png',state)
        job(raw/'book_cover.png',state4)
        if not views_only:
            for row in rows:
                shutil.copyfile(folder/row["folder"]/"3dpr.png",raw/("part_"+row["role"]+".png"))
        for key in hardware.keys() & parts.keys():
            job(raw/("part_"+key+".png"),[inst(sources[key],"steel")])
        details=[f"{d['width_mm']} × {d['height_mm']} mm; {d['assembly_depth']} mm assembled thickness.",
                 f"Two-piece assembly uses {len(d['nuts'])} {d['radius_name'].upper()} working nuts and {len(d['fasteners'])} M3 joining nuts and screws.",
                 'The one-piece Bambu Studio plate pauses after the base. Set the same height manually if slicing the STL.',
                 'Physical print and hardware fit have not been verified.',NOTICE]
        if d['mounts']:
            details.insert(2,"Leave both M6 end holes clear for mounting bolts." if d["width"] == 1
                           else "Leave the four plain M6 corner holes clear for mounting bolts.")
        if d['magnets']:details.insert(2,f"Fit {len(d['magnets'])} nominal 10 × 3 mm magnets; verify their polarity.")
        book=dict(cover_title='Captive-nut plate',cover_subtitle=f"{d['radius_name'].upper()} / {d['width']} × {d['height']} / {part['variant'].replace('variety_b','variety B').replace('_',' ')}",
                  logo_svg='source_file/oomlout_logo_unshaded_original.svg',logo_symbol_subpaths=3,project_url=URL,
                  project_name=name,details_title='Dimensions and preparation',details=details,summary_title='Printed parts',
                  hardware_title='Hardware',summary_step=True,summary_view='book_cover',signature_pages=4,
                  viewer_layout='a4-landscape-four-step',viewer_start='page-01')
        data=dict(style=json.loads((TOOLS/'style.json').read_bytes()),parts=parts,printed_keys=['base','face'],
                  configuration_title=book['cover_subtitle'],steps=steps,physical_item_count=sum(item['quantity'] for item in parts.values()),
                  source_sha256={(folder/'3dpr.stl').relative_to(ROOT).as_posix():hashlib.sha256((folder/'3dpr.stl').read_bytes()).hexdigest()},book=book)
        books.append((output,data))
    return jobs,books


def refresh_viewers(part_filter=""):
    """Republish offline readers without re-rendering unmodified assembly books."""
    count = 0
    for folder, record in records():
        if part_filter not in folder.name:
            continue
        output = folder / "assembly"
        manifest = json.loads((output / "assembly_manifest.json").read_bytes())
        report = json.loads((output / "validation.json").read_bytes())
        mesh = folder / "3dpr.stl"
        sources = {mesh.relative_to(ROOT).as_posix(): hashlib.sha256(mesh.read_bytes()).hexdigest()}
        if sources != manifest["source_sha256"]:
            raise ValueError(f"Rebuild the changed plate before refreshing {folder.name}")
        pdf = output / "assembly_instructions.pdf"
        if report["status"] != "passed" or report["pdf_sha256"] != hashlib.sha256(pdf.read_bytes()).hexdigest():
            raise ValueError(f"Check the PDF in {output}")
        assembly_viewer.publish(output=output, data=manifest)
        count += 1
    if not count:
        raise ValueError(f"No captive-nut plates match {part_filter!r}")
    print(f"Updated {count} offline viewers")


def main(**kwargs):
    kwargs.setdefault("book_workers", 4)
    kwargs.setdefault("viewers_only", False)
    if kwargs["viewers_only"]:
        return refresh_viewers(kwargs.get("filter", ""))
    views_only = kwargs.get("views_only",False)
    jobs,books=prepare(kwargs.get("filter", ""),views_only)
    executable=shutil.which('blender')
    if not executable:raise FileNotFoundError('Blender is required for assembly illustrations')
    hashfile=CACHE/'render_hashes.json'
    previous=json.loads(hashfile.read_bytes()) if hashfile.exists() else {}
    worker_hash=hashlib.sha256((TOOLS/'render.py').read_bytes()).hexdigest()
    source_hashes = {}
    hashes = {}
    render_groups = {}
    for job in jobs:
        sources = []
        for path, *_ in job['objects']:
            if path not in source_hashes:
                source_hashes[path] = hashlib.sha256(Path(path).read_bytes()).hexdigest()
            sources.append(source_hashes[path])
        hashes[job['target']] = hashlib.sha256(
            (worker_hash + json.dumps(job, sort_keys=True) + json.dumps(sources)).encode()
        ).hexdigest()
        scene = (tuple(job['eye']), job['size'], tuple(
            (digest, role, tuple(position), tuple(angles))
            for digest, (_, role, position, angles) in zip(sources, job['objects'], strict=True)
        ))
        render_groups.setdefault(scene, []).append(job)
    pending = []
    copies = []
    for group in render_groups.values():
        cached = [job for job in group if previous.get(job['target']) == hashes[job['target']]
                  and Path(job['target']).is_file()]
        if cached:
            representative = cached[0]
        else:
            representative = group[0]
            pending.append(representative)
        copies.extend((representative['target'], job['target']) for job in group
                      if job != representative and job not in cached)
    print(f'Rendering {len(pending)} assembly views and reusing {len(copies)} identical views', flush=True)
    def run(batch):
        selected=pending[batch::2]
        if not selected:return
        jobfile=CACHE/f'jobs_{batch}.json';jobfile.write_text(json.dumps(selected),encoding='utf-8')
        with (CACHE/f'blender_{batch}.log').open('w') as log:
            subprocess.run([executable,'--background','--threads','4','--python-exit-code','1','--python',str(TOOLS/'render.py'),'--',str(jobfile)],stdout=log,stderr=subprocess.STDOUT,check=True)
    with ThreadPoolExecutor(max_workers=2) as pool:list(pool.map(run,range(2)))
    for source, target in copies:
        shutil.copyfile(source, target)
    if kwargs.get('filter'):previous.update(hashes);hashes=previous
    hashfile.write_text(json.dumps(hashes,indent=2),encoding='utf-8')
    if views_only:
        return
    publish_books(books, workers=kwargs["book_workers"])


def publish_book(job):
    output, data = job
    with (output/'parts.csv').open('w',newline='',encoding='utf-8') as stream:
        writer=csv.writer(stream, lineterminator='\n');writer.writerow(['part','quantity','identity','short_url','source'])
        for item in data['parts'].values():writer.writerow([item['name'],item['quantity'],item['id'],item.get('short_url',''),item.get('identity_source','')])
    assembly_booklet.publish(output=output,data=data)
    assembly_booklet.review_outputs(output=output,data=data)
    assembly_viewer.publish(output=output,data=data)
    thumbnails=output/'thumbnails';thumbnails.mkdir(exist_ok=True)
    for index in range(1,len(data['steps'])+1):
        with Image.open(output/'cards'/f'step_{index:02d}.png') as source:
            picture=source.convert('RGB');picture.thumbnail((480,480),Image.Resampling.LANCZOS)
            picture.save(thumbnails/f'step_{index:02d}.png')
    with Image.open(output/'render/raw/book_cover.png') as source:
        picture=source.convert('RGBA');picture.thumbnail((360,360),Image.Resampling.LANCZOS)
        sheet=Image.new('RGB',picture.size,'white');sheet.paste(picture,mask=picture.getchannel('A'))
        sheet.save(output/'thumbnail.png')


def publish_books(books, **kwargs):
    # PDF composition and page rendering use process-global library state.
    workers = min(kwargs.get("workers", 4),len(books))
    if workers > 1:
        with ProcessPoolExecutor(max_workers=workers) as pool:
            list(pool.map(publish_book,books))
    else:
        for book in books:
            publish_book(book)
    print(f'Published {len(books)} assembly books',flush=True)

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    options = parser.add_mutually_exclusive_group()
    options.add_argument('--viewers-only', action='store_true', help='Refresh HTML using checked books and inventories')
    options.add_argument('--views-only',action='store_true',help='Prepare the cumulative views before the indexed pieces are available')
    main(**vars(parser.parse_args()))
