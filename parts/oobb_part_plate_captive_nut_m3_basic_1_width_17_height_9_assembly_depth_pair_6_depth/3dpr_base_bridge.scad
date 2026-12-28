// Base SHA256 89e72797ac1352c11b5c87f5ed55a41db5e6a56812706577630c8042cd62d944
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -112.5], [0.0, -105.0], [0.0, -97.5], [0.0, -90.0], [0.0, -82.5], [0.0, -75.0], [0.0, -67.5], [0.0, -52.5], [0.0, -45.0], [0.0, -37.5], [0.0, -30.0], [0.0, -22.5], [0.0, -15.0], [0.0, -7.5], [0.0, 7.5], [0.0, 15.0], [0.0, 22.5], [0.0, 30.0], [0.0, 37.5], [0.0, 45.0], [0.0, 52.5], [0.0, 67.5], [0.0, 75.0], [0.0, 82.5], [0.0, 90.0], [0.0, 97.5], [0.0, 105.0], [0.0, 112.5]];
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
