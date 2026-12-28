// Base SHA256 6c0ddf48f7bd81d54433882d1b3f151302a26861d5465d8969cc36ad9218eeac
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -60.0], [0.0, -52.5], [0.0, -45.0], [0.0, -37.5], [0.0, -30.0], [0.0, -22.5], [0.0, -15.0], [0.0, -7.5], [0.0, 7.5], [0.0, 15.0], [0.0, 22.5], [0.0, 30.0], [0.0, 37.5], [0.0, 45.0], [0.0, 52.5], [0.0, 60.0]];
module base() {
    include <3dpr_base.scad>
}
difference() {
    base();
    for (p=centres) translate([p[0],p[1],-0.01]) {
        translate([-span/2,-bore/2,0]) cube([span,bore,layer+0.01]);
        translate([-bore/2,-bore/2,0]) cube([bore,bore,2*layer+0.01]);
    }
}
