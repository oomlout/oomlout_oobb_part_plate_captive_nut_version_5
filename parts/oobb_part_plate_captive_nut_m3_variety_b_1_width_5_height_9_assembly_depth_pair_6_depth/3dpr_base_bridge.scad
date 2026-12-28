// Base SHA256 e8c9f63b007c10c474a51b4f323db6693e34bb8757cf0a6cdd417fca1e0da581
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -15.0], [0.0, -7.5], [0.0, 0.0], [0.0, 7.5], [0.0, 15.0]];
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
