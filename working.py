import copy

def main(**kwargs):
    run_oomp_populate = kwargs.get("run_oomp_populate", True)
    #run_oomp_populate = False
    kwargs["run_oomp_populate"] = run_oomp_populate

    run_oomp = kwargs.get("run_oomp", True)
    #run_oomp = False
    kwargs["run_oomp"] = run_oomp

    run_scad = kwargs.get("run_scad", True)
    #run_scad = False
    kwargs["run_scad"] = run_scad

    run_action = kwargs.get("run_action", True)
    #run_action = False
    kwargs["run_action"] = run_action

    generate_stl = kwargs.get("generate_stl", True)
    #generate_stl = True
    kwargs["generate_stl"] = generate_stl

    kwargs.setdefault("run_solidcraft", False)

    run(**kwargs)

def run(**kwargs):

    presentation = kwargs.pop("run_presentation", False)
    # SolidCraft code remains available separately, outside this pipeline.
    kwargs.pop("run_solidcraft", None)
    kwargs.pop("solidcraft_context", None)
    kwargs["wait_for_completion"] = True

    if kwargs.get("run_oomp_populate", False):
        import working_oomp_populate
        working_oomp_populate.main(**kwargs)

    if kwargs.get("run_oomp", False):
        import working_oomp
        working_oomp.main(**kwargs)

    if kwargs.get("run_scad", False):        
        kwargs2 = copy.deepcopy(kwargs)
        if kwargs.get("generate_stl", False):
            kwargs2["typ"] = "all"
        import working_scad
        working_scad.main(**kwargs2)

    #add run_svg
    if kwargs.get("run_svg", False):        
        import working_svg
        working_svg.main(**kwargs)


    if kwargs.get("run_action", False):
        import working_action
        working_action.main(**kwargs)    

    if presentation:
        import render_plates
        render_plates.main(part_filter=kwargs.get("filter", ""))
        if kwargs.get("generate_stl", False):
            import working_assembly
            working_assembly.main(filter=kwargs.get("filter", ""))

    if kwargs.get("run_scad", False) and kwargs.get("navigation", True):
        # Refresh after CAD exports and presentation so every download is listed.
        import working_navigation
        working_navigation.generate_navigation()

    if kwargs.get("run_scad", False) and kwargs.get("generate_stl", False) and presentation:
        import working_3mf
        working_3mf.main(filter=kwargs.get("filter", ""), slice_profiles=kwargs.get("slice_profiles", False))




if __name__ == '__main__':
    kwargs = {}
    main(**kwargs)
