"""Add assembled pause-print files without regenerating any existing outputs."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import yaml

from pause_print import export

ROOT = Path(__file__).resolve().parent


def main(part_filter="", workers=2):
    metadata = [p for p in sorted((ROOT / "parts").glob("*/working.yaml"))
                if part_filter in p.parent.name]
    if not metadata:
        raise ValueError(f"No parts match {part_filter!r}")

    def build(path):
        part = yaml.safe_load(path.read_text(encoding="utf-8"))
        target = export(part, path.parent)
        print(target.relative_to(ROOT), flush=True)
        return target

    with ThreadPoolExecutor(max_workers=workers) as pool:
        results = list(pool.map(build, metadata))
    print(f"Added pause-print format for {len(results)} assemblies", flush=True)
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter", default="")
    parser.add_argument("--workers", type=int, choices=(1, 2), default=2)
    args = parser.parse_args()
    main(args.filter, args.workers)
