"""Generate native SolidCraft files; additional exports are opt-in."""
import argparse
import copy
import json
import os
from pathlib import Path

PROJECT = Path(__file__).resolve().parent
CAD_API = "solidcraft"
# Optional cosmetic detail for positive screws, nuts and bearings.
RENDER_DETAIL = False
# Generate only native .solidcraft files by default.
EXPORT_STL = False
EXPORT_EXTRAS = False  # STEP and PNG previews.
VERIFY_SOLIDCRAFT = False


def get_plate(thing, **kwargs):
    from oobb_solidcraft import api
    from working_scad import draw_plate
    return draw_plate(thing, api, **kwargs)


def build_policy():
    """Share the stdlib-only per-part policy with the normal SCAD Python."""
    import working_cad
    return working_cad


def finite_hole_arrays(oobb):
    # Load this stdlib-only adapter without importing the CAD environment into
    # the user's legacy Python. Both backends execute the same implementation.
    import importlib.util
    config = configuration()
    helper = Path(os.environ.get("OOBB_SOLIDCRAFT_ROOT", config["helper_root"]))
    path = helper / "oobb_solidcraft/hole_arrays.py"
    spec = importlib.util.spec_from_file_location("plate_finite_hole_arrays", path)
    adapter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(adapter)
    return adapter.finite_hole_arrays(oobb)


# Shared support is stdlib-only here; CAD imports run in the configured Python.
def launch_support():
    import importlib.util
    config = json.loads((PROJECT / "solidcraft/config.json").read_text(encoding="utf-8"))
    helper = Path(os.environ.get("OOBB_SOLIDCRAFT_ROOT", config["helper_root"]))
    path = helper / "components/project_launcher/working.py"
    if not path.is_file():
        raise RuntimeError(f"SolidCraft launcher unavailable: {path}; check solidcraft/config.json")
    spec = importlib.util.spec_from_file_location("_project_solidcraft_launcher", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def configuration():
    return launch_support().configuration(PROJECT)


def main(*, solidcraft_context=None, **kwargs):
    context = dict(solidcraft_context or {})
    context.setdefault("export_stl", EXPORT_STL)
    context.setdefault("export_extras", EXPORT_EXTRAS)
    context["verify_solidcraft"] = kwargs.pop("verify_solidcraft", context.get("verify_solidcraft", VERIFY_SOLIDCRAFT))
    return launch_support().main(project_dir=PROJECT, solidcraft_context=context, **kwargs)


def publish(summary):
    if not any(result["status"] == "success" for result in summary["results"]):
        return
    return launch_support().publish(summary, project_dir=PROJECT)


def worker(part_filter, modes, *, export_stl=False, export_extras=False, verify_solidcraft=False):
    import importlib.util
    spec = importlib.util.spec_from_file_location("_nut_bridge_reuse", PROJECT / "components/nut_bridge_reuse/working.py")
    reuse = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(reuse)
    with reuse.native_bridge_reuse():
        return launch_support().worker(part_filter, modes, project_dir=PROJECT,
            export_stl=export_stl, export_extras=export_extras, verify_solidcraft=verify_solidcraft)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Build every enabled part as native SolidCraft only; other exports are opt-in.")
    parser.add_argument("--worker", action="store_true", help=argparse.SUPPRESS)
    parser.add_argument("--filter", default="", help="Optional part ID substring; default builds all parts.")
    parser.add_argument("--modes", nargs="+", choices=["true", "3dpr"], default=None)
    parser.add_argument("--stl", action=argparse.BooleanOptionalAction, default=EXPORT_STL,
                        help="Also export STL files (default: off).")
    parser.add_argument('--extras', action=argparse.BooleanOptionalAction, default=EXPORT_EXTRAS,
                        help='Also generate STEP and PNG previews (default: off).')
    parser.add_argument('--verify', action=argparse.BooleanOptionalAction, default=VERIFY_SOLIDCRAFT,
                        help='Run reference geometry, reopening and export verification (default: off).')
    args = parser.parse_args()
    modes = args.modes or configuration()["modes"]
    if args.worker:
        worker(args.filter, modes, export_stl=args.stl, export_extras=args.extras, verify_solidcraft=args.verify)
    else:
        main(solidcraft_context={"part_filter": args.filter, "modes": modes, "export_stl": args.stl, "export_extras": args.extras, "verify_solidcraft": args.verify})
