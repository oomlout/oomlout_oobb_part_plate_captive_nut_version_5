"""Keep bridge reuse scoped and distinguish every block size."""
import importlib.util
from pathlib import Path
import sys
from types import ModuleType
import unittest
from unittest.mock import patch

spec=importlib.util.spec_from_file_location('bridge_reuse_test',Path(__file__).resolve().parents[1]/'components/nut_bridge_reuse/working.py')
reuse=importlib.util.module_from_spec(spec); spec.loader.exec_module(reuse)


class BridgeReuseTests(unittest.TestCase):
    def test_only_identical_nut_blocks_are_reused_and_context_restores(self):
        original_family=lambda geometry,thing: 'original'
        original_key=lambda geometry,name: 'original key'
        ns={'reusable_family':original_family,'geometry_key':original_key}
        exec('def compile_thing(): pass',ns)
        compiler=ModuleType('oobb_solidcraft.compiler'); compiler.compile_thing=ns['compile_thing']
        pipeline=ModuleType('oobb_solidcraft.pipeline'); pipeline.compile_thing=ns['compile_thing']
        package=ModuleType('oobb_solidcraft'); package.compiler=compiler; package.pipeline=pipeline
        with patch.dict(sys.modules,{'oobb_solidcraft':package,'oobb_solidcraft.compiler':compiler,'oobb_solidcraft.pipeline':pipeline}):
            with self.assertRaisesRegex(RuntimeError,'test failure'):
                with reuse.native_bridge_reuse():
                    cube=dict(kind='cube',intent={'shape':'oobb_nut'},size=[3.5,6.5,0.3])
                    self.assertEqual(ns['reusable_family'](cube,{}),'captive_nut_bridge')
                    key=ns['geometry_key'](cube,'captive_nut_bridge')
                    self.assertNotEqual(key,ns['geometry_key']({**cube,'size':[3.5,3.5,0.3]},'captive_nut_bridge'))
                    self.assertEqual(ns['reusable_family']({**cube,'intent':{'shape':'cube'}},{}),'original')
                    raise RuntimeError('test failure')
        self.assertIs(ns['reusable_family'],original_family)
        self.assertIs(ns['geometry_key'],original_key)

    def test_cut_batches_remap_bindings_without_changing_input(self):
        plan={'commands':[
            {'command':'solid.combine','params':{'target':'plate','tools':['a','b','c','d','e'],'operation':'cut'}},
            {'command':'timeline.rename','params':{'feature':{'command_index':0,'binding':'feature'},'name':'pockets'}},
            {'command':'solid.combine','params':{'target':'plate','tools':['f','g','h'],'operation':'cut'}},
            {'command':'timeline.rename','params':{'feature':{'command_index':2,'binding':'feature'},'name':'more'}}],
            'features':[{'command_index':2}]}
        plan['alias']=plan['commands'][3]['params']['feature']
        result=reuse.bounded_cuts(plan,2)
        self.assertEqual(len(plan['commands']),4)
        self.assertEqual([c['params']['tools'] for c in result['commands'] if c['command']=='solid.combine'],[['a','b'],['c','d'],['e'],['f','g'],['h']])
        self.assertEqual(result['commands'][3]['params']['feature']['command_index'],2)
        self.assertEqual(result['commands'][6]['params']['feature']['command_index'],5)
        self.assertEqual(result['features'][0]['command_index'],5)
        self.assertEqual(result['alias']['command_index'],5)
