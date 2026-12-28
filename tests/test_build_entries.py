"""Exercise build entry points without running CAD, population or project actions."""
import importlib.util
from pathlib import Path
import sys
from types import SimpleNamespace
import unittest
from unittest.mock import patch

PROJECT = Path(__file__).resolve().parents[1]
BACKENDS = (
    "working_oomp_populate", "working_oomp", "working_scad",
    "working_svg", "working_action", "working_solidcraft",
)


def load(filename):
    spec = importlib.util.spec_from_file_location("entry_test_" + filename, PROJECT / filename)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def run_entry(filename, **kwargs):
    calls = []
    def record(name):
        return SimpleNamespace(main=lambda **options: calls.append((name, options)))
    modules = {name: record(name) for name in BACKENDS}
    modules["working_scad"].export_pieces = record("export_pieces").main
    modules["working_printed_pieces"] = record("working_printed_pieces")
    modules["working_scene"] = record("working_scene")
    modules["action_generate_readmes"] = SimpleNamespace(generate=lambda: calls.append(("readmes", {})))
    modules["render_plates"] = record("render_plates")
    modules["working_assembly"] = record("working_assembly")
    modules["working_3mf"] = record("working_3mf")
    modules["working_layered"] = record("working_layered")
    modules["working_showcase"] = record("working_showcase")
    modules["working_navigation"] = SimpleNamespace(generate_navigation=lambda: None)
    modules["working"] = load("working.py")
    with patch.dict(sys.modules, modules):
        load(filename).main(**kwargs)
    return calls


class BuildEntryTests(unittest.TestCase):
    def test_make_all_runs_openscad_after_population(self):
        calls = run_entry("action_make_all.py")
        self.assertEqual([name for name, _ in calls], [*BACKENDS[:3], "export_pieces", "working_printed_pieces", "render_plates", "working_assembly", "working_3mf", "working_layered", "working_scene", "readmes", "working_showcase"])
        self.assertTrue(calls[1][1]["wait_for_completion"])
        part = ""
        for _, options in calls[:5]:
            self.assertEqual(options["filter"], part)
        self.assertTrue(calls[2][1]["generate_stl"])
        self.assertEqual(calls[2][1]["save_type"], "none")
        self.assertTrue(calls[2][1]["generate_png"])
        self.assertEqual(calls[-7], ("render_plates", {"part_filter": part}))
        self.assertEqual(calls[-6], ("working_assembly", {"filter": part}))
        self.assertEqual(dict(calls)["working_3mf"], {"filter": part, "slice_profiles": False})
        self.assertEqual(dict(calls)["working_scene"], {"filter": part})

    def test_make_all_cannot_enable_legacy_stl_through_stale_options(self):
        calls = run_entry("action_make_all.py", generate_stl=True, save_type="all", typ="all")
        scad_options = dict(calls)["working_scad"]
        self.assertTrue(scad_options["generate_stl"])
        self.assertEqual(scad_options["save_type"], "none")

    def test_make_all_still_accepts_a_single_part_filter(self):
        part = "oobb_part_plate_captive_nut_m6_basic_3_width_3_height_12_assembly_depth_base_9_depth"
        calls = run_entry("action_make_all.py", filter=part)
        for _, options in calls[:5]:
            self.assertEqual(options["filter"], part)
        self.assertEqual(calls[-7], ("render_plates", {"part_filter": part}))
        self.assertEqual(calls[-6], ("working_assembly", {"filter": part}))
        self.assertEqual(dict(calls)["working_3mf"], {"filter": part, "slice_profiles": False})
        self.assertEqual(dict(calls)["working_scene"], {"filter": part})

    def test_stack_selection_and_slicing(self):
        calls = dict(run_entry("action_make_all.py", filter="_1_width_", slice_profiles=True))
        self.assertEqual(calls["working_layered"], {"filter":"_1_width_", "slice_profiles":True})

    def test_make_all_preserves_explicit_native_opt_out(self):
        calls = run_entry("action_make_all.py", run_solidcraft=False)
        self.assertNotIn("working_solidcraft", [name for name, _ in calls])

    def test_make_all_ignores_stale_native_opt_in(self):
        calls=run_entry("action_make_all.py",run_solidcraft=True)
        self.assertNotIn("working_solidcraft",[name for name,_ in calls])

    def test_missing_export_flags_default_to_native_only(self):
        calls = []
        native = SimpleNamespace(main=lambda **options: calls.append(options))
        with patch.dict(sys.modules, {"working_solidcraft": native}):
            load("working.py").run(run_solidcraft=True)
        self.assertEqual(calls, [])

    def test_scad_scripts_exclude_native_even_with_inherited_flag(self):
        for filename in ("action_make_scad.py", "action_make_scad_no_stl.py"):
            with self.subTest(filename=filename):
                calls = run_entry(filename, run_solidcraft=True)
                expected = list(BACKENDS[:3])
                if filename == "action_make_scad.py":
                    expected.extend(["export_pieces", "working_printed_pieces"])
                self.assertEqual([name for name, _ in calls], [*expected, "readmes", "working_showcase"])
