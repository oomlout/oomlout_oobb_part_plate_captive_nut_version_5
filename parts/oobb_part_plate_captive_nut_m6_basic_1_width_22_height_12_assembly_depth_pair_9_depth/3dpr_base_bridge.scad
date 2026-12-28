// Base SHA256 f6089daeb2b7e92e174f5d9cc886b1d549d1794311ae2bf5e923d11c8994b277
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 6.5;
span = 11.9;
centres = [[0.0, -157.5], [0.0, -142.5], [0.0, -127.5], [0.0, -112.5], [0.0, -97.5], [0.0, -82.5], [0.0, -67.5], [0.0, -52.5], [0.0, -37.5], [0.0, -22.5], [0.0, -7.5], [0.0, 7.5], [0.0, 22.5], [0.0, 37.5], [0.0, 52.5], [0.0, 67.5], [0.0, 82.5], [0.0, 97.5], [0.0, 112.5], [0.0, 127.5], [0.0, 142.5], [0.0, 157.5]];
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
