// Base SHA256 7a56be37afd017b1afe4bd4b7ec8f7a75c0c63f7fac00e0eaa27a712a139f86d
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -97.5], [0.0, -90.0], [0.0, -82.5], [0.0, -75.0], [0.0, -67.5], [0.0, -60.0], [0.0, -52.5], [0.0, -45.0], [0.0, -30.0], [0.0, -22.5], [0.0, -15.0], [0.0, -7.5], [0.0, 0.0], [0.0, 7.5], [0.0, 15.0], [0.0, 22.5], [0.0, 30.0], [0.0, 45.0], [0.0, 52.5], [0.0, 60.0], [0.0, 67.5], [0.0, 75.0], [0.0, 82.5], [0.0, 90.0], [0.0, 97.5]];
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
