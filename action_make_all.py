"""Build all combined plate pairs using OpenSCAD, then render and document."""
def main(**kwargs):
    kwargs.setdefault("filter", "")
    kwargs.update(run_oomp_populate=True, run_oomp=True, run_scad=True,
                  run_solidcraft=False, run_action=False, run_svg=False)
    kwargs.setdefault("generate_stl", True)
    kwargs.setdefault("generate_png", True)
    kwargs.setdefault("generate_dxf", True)
    kwargs.setdefault("run_presentation", True)
    kwargs.setdefault("modes", ["true", "3dpr"])
    kwargs["save_type"] = "none"
    import working
    working.run(**kwargs)

if __name__ == "__main__":
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--filter',default='')
    parser.add_argument('--slice',action='store_true',dest='slice_profiles')
    main(**vars(parser.parse_args()))
    import working_showcase
    working_showcase.main(render=True)
