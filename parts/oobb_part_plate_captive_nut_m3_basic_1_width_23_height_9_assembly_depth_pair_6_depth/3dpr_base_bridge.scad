// Base SHA256 40a0392dc6a835a76fc02ff54c2c34ef95c49839598176ab8ecac02af3a5331e
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -157.5], [0.0, -150.0], [0.0, -142.5], [0.0, -135.0], [0.0, -127.5], [0.0, -120.0], [0.0, -112.5], [0.0, -105.0], [0.0, -90.0], [0.0, -82.5], [0.0, -75.0], [0.0, -67.5], [0.0, -60.0], [0.0, -52.5], [0.0, -45.0], [0.0, -37.5], [0.0, -22.5], [0.0, -15.0], [0.0, -7.5], [0.0, 0.0], [0.0, 7.5], [0.0, 15.0], [0.0, 22.5], [0.0, 37.5], [0.0, 45.0], [0.0, 52.5], [0.0, 60.0], [0.0, 67.5], [0.0, 75.0], [0.0, 82.5], [0.0, 90.0], [0.0, 105.0], [0.0, 112.5], [0.0, 120.0], [0.0, 127.5], [0.0, 135.0], [0.0, 142.5], [0.0, 150.0], [0.0, 157.5]];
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
