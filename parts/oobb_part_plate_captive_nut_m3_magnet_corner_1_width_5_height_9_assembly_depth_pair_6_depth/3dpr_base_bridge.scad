// Base SHA256 38be7dd23519a623e17e7c4643004860fb08891d1f64325d4ed6826091ecb731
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
