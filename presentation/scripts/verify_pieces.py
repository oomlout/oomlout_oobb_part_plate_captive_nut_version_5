"""Check the source definitions, individual prints and links in each book."""
from pathlib import Path
import hashlib
import json
import sys

import fitz
import numpy as np
from PIL import Image
import yaml

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from working_oomp_populate import catalogue, definition_id
from working_printed_pieces import links


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def triangles(path):
    # Binary STL, excluding normals and attribute bytes.
    dtype = np.dtype([("normal","<3f4"),("triangle","<f4",(3,3)),("attr","<u2")])
    return np.fromfile(path,offset=84,dtype=dtype)["triangle"].astype(np.float64)


def measures(faces):
    a,b,c = faces.transpose(1,0,2)
    volume = np.einsum("ij,ij->",a,np.cross(b,c))/6
    points = faces.reshape(-1,3)
    return np.r_[points.min(axis=0),points.max(axis=0),volume]


def verify(**kwargs):
    check_books = kwargs.get("books", True)
    seen = set()
    for source in catalogue():
        identity = definition_id(source)
        folder = ROOT/"parts"/identity
        record = yaml.safe_load((folder/"working.yaml").read_bytes())
        intermediate = yaml.safe_load((ROOT/"parts_source"/identity/"working.yaml").read_bytes())
        for key in ("printed_pieces","pitch_mm","variant","radius_name","width","height","depth","helpers"):
            assert source[key] == record["oobb_details"][key] == intermediate["oobb_details"][key], (identity,key)
        layout = record["plate_layout"]
        pair = triangles(folder/"3dpr.stl")
        boundary = (layout["height_mm"] + layout["print_gap"])/2
        base = pair[:,:,1].max(axis=1)<boundary
        assert np.all(pair[~base,:,1]>boundary)
        if check_books:
            assembly = folder/"assembly"
            manifest = json.loads((assembly/"assembly_manifest.json").read_bytes())
            rows = json.loads((folder/"pieces.json").read_bytes())
            assert len(rows)==2 and manifest["printed_piece_count"]==2
            pdf = fitz.open(assembly/"assembly_instructions.pdf")
            assert len(pdf)==8
            viewer = (assembly/"assembly_instructions.html").read_text(encoding="utf-8")
        for spec in source["printed_pieces"]:
            index, role = spec["index"],spec["role"]
            production = pair[base if role=="base" else ~base]
            if role=="face":
                production[:,:,1] -= layout["face_offset_y"]
            mesh = folder/f"3dpr_{role}.stl"
            individual = measures(triangles(mesh))
            assert np.isclose(individual[2],0) and individual[-1]>0
            assert np.allclose(individual,measures(production),rtol=2e-6,atol=2e-5), (identity,role,individual,measures(production))
            urls = links(record,index)
            assert urls["a"] not in seen
            seen.add(urls["a"])
            if not check_books:
                continue
            leaf = folder/f"part_{index}"
            row = rows[index-1]
            assert row==yaml.safe_load((leaf/"piece.yaml").read_bytes())
            assert row["links"]==urls and row["role"]==role
            assert row["plate"]==spec["plate"]
            with Image.open(leaf/"3dpr.png") as image:
                image.verify()
            for ext in ("stl","scad"):
                assert digest(leaf/f"3dpr.{ext}")==digest(folder/f"3dpr_{role}.{ext}")
            assert all(url in (leaf/"README.md").read_text(encoding="utf-8") for url in urls.values())
            assert manifest["parts"][role]["short_url"]==urls["a"]
            assert urls["a"] in (assembly/"parts.csv").read_text(encoding="utf-8")
            assert urls["a"] in viewer
            for page in (2,3):
                assert urls["a"] in {link.get("uri") for link in pdf[page].get_links()}, (identity,page,role)
        if check_books:
            pdf.close()
        print("PASS",identity,flush=True)
    print(f"{len(seen)} unique printed pieces checked. Books checked {check_books}")


if __name__=="__main__":
    verify(books="--geometry-only" not in sys.argv)
