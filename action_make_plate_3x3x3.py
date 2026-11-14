"""Regenerate the 3x3 M6 basic base and face; legacy entry-point filename."""
import working

PART = "oobb_part_plate_captive_nut_m6_basic_3_width_3_height"


def main():
    working.run(
        run_scad=True, generate_stl=False, filter=PART,
        navigation=False, modes=["true", "3dpr"],
        run_solidcraft=True, export_stl=True, solidcraft_context={"part_filter": PART},
    )


if __name__ == "__main__":
    main()
