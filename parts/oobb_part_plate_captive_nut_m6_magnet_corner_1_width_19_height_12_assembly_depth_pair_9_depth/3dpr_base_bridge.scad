// Base SHA256 04e2c9d98a498fd2f83865b3c27801d747dfa3c8504d757032d2b7dcb0df0a34
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 6.5;
span = 11.9;
centres = [[0.0, -120.0], [0.0, -105.0], [0.0, -90.0], [0.0, -75.0], [0.0, -60.0], [0.0, -45.0], [0.0, -30.0], [0.0, -15.0], [0.0, 0.0], [0.0, 15.0], [0.0, 30.0], [0.0, 45.0], [0.0, 60.0], [0.0, 75.0], [0.0, 90.0], [0.0, 105.0], [0.0, 120.0]];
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
