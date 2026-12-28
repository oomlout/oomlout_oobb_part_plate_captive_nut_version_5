"""Project orchestration checks; run with python -m unittest discover -s tests."""
import sys
from pathlib import Path
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import working
import action_make_all
import working_solidcraft


class IntegrationTests(unittest.TestCase):
    def test_make_all_selects_full_catalogue_for_openscad(self):
        with patch.object(working, "run") as run:
            action_make_all.main()
        options = run.call_args.kwargs
        self.assertTrue(options["run_scad"])
        self.assertFalse(options["run_solidcraft"])
        self.assertEqual(options["filter"], "")
        self.assertTrue(options["generate_stl"])
        self.assertTrue(options["run_presentation"])
        self.assertEqual(options["modes"],["true","3dpr"])

    def test_population_finishes_and_native_is_not_called(self):
        events = []
        def module(name):
            return SimpleNamespace(main=lambda **kw: events.append((name, kw)))
        names = ("working_oomp_populate", "working_oomp", "working_scad", "working_svg", "working_action", "working_solidcraft")
        modules = {name: module(name) for name in names}
        modules["action_generate_readmes"] = SimpleNamespace(generate=lambda: events.append(("navigation", {})))
        modules["working_showcase"] = module("showcase")
        with patch.dict(sys.modules, modules):
            working.run(run_oomp_populate=True, run_oomp=True, run_scad=True, run_svg=True, run_action=True, run_solidcraft=True, solidcraft_context={"part_filter": "sample"})
        self.assertEqual([name for name, _ in events], [*names[:-1], "navigation", "showcase"])
        for name, options in events[:-2]:
            self.assertNotIn("solidcraft_context", options)
            self.assertTrue(options["wait_for_completion"])
    def test_stale_native_flag_does_not_launch_native(self):
        native=Mock(side_effect=RuntimeError("must not launch"))
        with patch.dict(sys.modules, {"working_solidcraft": SimpleNamespace(main=native)}):
            working.run(run_solidcraft=True)
        native.assert_not_called()

    def test_scad_only_does_not_invoke_native(self):
        native = Mock()
        with patch.dict(sys.modules, {"working_solidcraft": SimpleNamespace(main=native)}):
            working.run(run_solidcraft=False)
        native.assert_not_called()

    def test_no_native_laser_fallback(self):
        with self.assertRaisesRegex(ValueError, "laser stays on SCAD"):
            working_solidcraft.main(solidcraft_context={"modes": ["laser"]})


if __name__ == "__main__":
    unittest.main()
