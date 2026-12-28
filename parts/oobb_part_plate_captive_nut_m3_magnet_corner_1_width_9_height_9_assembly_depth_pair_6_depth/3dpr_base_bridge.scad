// Base SHA256 c3e9b158c941511ca43d38618796e434fef4d24c068b582f8a72ab03b4d2adc2
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -45.0], [0.0, -37.5], [0.0, -30.0], [0.0, -22.5], [0.0, -15.0], [0.0, -7.5], [0.0, 7.5], [0.0, 15.0], [0.0, 22.5], [0.0, 30.0], [0.0, 37.5], [0.0, 45.0]];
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
