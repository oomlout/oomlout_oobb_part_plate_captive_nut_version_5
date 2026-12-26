"""Use the same definition loader for helper selection and production."""
from pathlib import Path
from part_details import definition_id, load_definitions

ROOT = Path(__file__).resolve().parents[1]


def catalogue():
    records = []
    for source in load_definitions(ROOT):
        records.append(dict(source, id=definition_id(source)))
    return records


def lookup(part_id):
    for part in catalogue():
        if part["id"] == part_id:
            return part
    raise ValueError(f"Unknown part {part_id}")
