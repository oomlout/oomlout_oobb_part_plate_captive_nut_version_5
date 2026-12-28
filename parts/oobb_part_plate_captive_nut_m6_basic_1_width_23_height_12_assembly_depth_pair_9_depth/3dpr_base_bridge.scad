// Base SHA256 4f08cc5574310e1dab7a0fc19ab21d3f258f21970109b24aa94518656575db99
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 6.5;
span = 11.9;
centres = [[0.0, -165.0], [0.0, -150.0], [0.0, -135.0], [0.0, -120.0], [0.0, -105.0], [0.0, -90.0], [0.0, -75.0], [0.0, -60.0], [0.0, -45.0], [0.0, -30.0], [0.0, -15.0], [0.0, 0.0], [0.0, 15.0], [0.0, 30.0], [0.0, 45.0], [0.0, 60.0], [0.0, 75.0], [0.0, 90.0], [0.0, 105.0], [0.0, 120.0], [0.0, 135.0], [0.0, 150.0], [0.0, 165.0]];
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
