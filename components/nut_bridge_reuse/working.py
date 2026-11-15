"""Reuse identical OOBB nut bridge blocks in this project's native compiler."""
from contextlib import contextmanager
import json
import copy


def bounded_cuts(plan, limit=32):
    """A minus a union of cutters equals successive differences; cap kernel work."""
    plan = copy.deepcopy(plan)
    commands, indices = [], {}
    for index, command in enumerate(plan['commands']):
        params = command.get('params', {})
        tools = params.get('tools', [])
        if command['command']=='solid.combine' and params.get('operation')=='cut' and len(tools)>limit:
            for start in range(0,len(tools),limit):
                piece=copy.deepcopy(command)
                piece['params']['tools']=tools[start:start+limit]
                commands.append(piece)
        else:
            commands.append(command)
        indices[index]=len(commands)-1
    visited=set()
    def remap(value):
        if isinstance(value,(dict,list)):
            if id(value) in visited: return
            visited.add(id(value))
        if isinstance(value,dict):
            if 'command_index' in value:
                value['command_index']=indices[value['command_index']]
            for child in value.values(): remap(child)
        elif isinstance(value,list):
            for child in value: remap(child)
    plan['commands']=commands
    remap(plan)
    plan.setdefault('boolean_optimizations',[]).append({'kind':'bounded_pocket_cuts','max_tools':limit})
    return plan


@contextmanager
def native_bridge_reuse():
    from oobb_solidcraft.compiler import compile_thing
    namespace = compile_thing.__globals__
    original_family = namespace['reusable_family']
    original_key = namespace['geometry_key']

    def family(geometry, thing):
        if geometry['kind'] == 'cube' and geometry.get('intent', {}).get('shape') == 'oobb_nut':
            return 'captive_nut_bridge'
        return original_family(geometry, thing)

    def key(geometry, name):
        if name == 'captive_nut_bridge':
            return name + ':' + json.dumps(geometry['size'])
        return original_key(geometry, name)

    import oobb_solidcraft.pipeline as pipeline
    original_compile = pipeline.compile_thing
    pipeline.compile_thing = lambda thing: bounded_cuts(original_compile(thing))
    namespace['reusable_family'], namespace['geometry_key'] = family, key
    try:
        yield
    finally:
        pipeline.compile_thing = original_compile
        namespace['reusable_family'], namespace['geometry_key'] = original_family, original_key
